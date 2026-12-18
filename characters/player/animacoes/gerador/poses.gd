extends RefCounted
## Poses-chave e animações da protagonista. Cada função monta poses (vocabulário em
## pose_rig.gd) e chama generator.make() com as chaves no tempo. Para criar uma animação nova,
## escreva uma função aqui, chame-a em build() e rode o gerador (comando no generator.gd).
## Nomes de animação ficam em português: são eles que os AttackData citam no campo animation.

const EULER := ["pelvis", "torso", "head", "wrist_r", "wrist_l", "clavicle_r", "clavicle_l", "foot_rot_r", "foot_rot_l"]

var rig
var gen
var BASE: Dictionary
var AIR: Dictionary


## Pose completa: os controles de over por cima de base (BASE, a guarda, se omitida).
func pose(over: Dictionary, base = null) -> Dictionary:
	return rig.full(over, BASE if base == null else base)


## Mistura linear de duas poses (w = 0 dá a, w = 1 dá b).
func mix(a: Dictionary, b: Dictionary, w: float) -> Dictionary:
	return gen.lerp_pose(a, b, w)


## Espelha a pose (troca direita e esquerda).
func mirror(p: Dictionary) -> Dictionary:
	var out := {}
	for k: String in p:
		var v = p[k]
		var nk := k
		if k.ends_with("_r"):
			nk = k.left(-2) + "_l"
		elif k.ends_with("_l"):
			nk = k.left(-2) + "_r"
		if v is Vector3:
			if k.begins_with("hand_"):
				v = Vector3(-v.x, v.y, v.z)
			elif EULER.has(k):
				v = Vector3(v.x, -v.y, -v.z)
			else:
				v = Vector3(-v.x, v.y, v.z)
		out[nk] = v
	return out


func build() -> void:
	# Guarda de combate: pé esquerdo à frente, lâminas em alturas diferentes.
	BASE = rig.full({
		"hips": Vector3(0, -0.07, 0.01),
		"pelvis": Vector3(0, -12, 0),
		"torso": Vector3(-6, 8, 0),
		"head": Vector3(-3, 4, 0),
		"hand_r": Vector3(-30, -50, 0.65),
		"hand_l": Vector3(22, -12, 0.6),
		"foot_r": Vector3(0.14, 0.078, 0.13),
		"foot_l": Vector3(-0.13, 0.078, -0.10),
		"foot_rot_r": Vector3(0, -25, 0),
		"foot_rot_l": Vector3(0, 10, 0),
	})
	AIR = air(BASE)
	idle()
	run()
	dash()
	slide()
	jumps()
	landing()
	parry()
	hurt()
	death()
	blades()
	gauntlets()
	special()


## Pernas recolhidas para golpes no ar.
func air(p: Dictionary) -> Dictionary:
	return pose({
		"hips": Vector3(p.hips.x, maxf(p.hips.y, -0.02), p.hips.z),
		"foot_r": Vector3(0.11, 0.3, -0.1), "foot_rot_r": Vector3(-30, 0, 0),
		"foot_l": Vector3(-0.1, 0.16, 0.08), "foot_rot_l": Vector3(-45, 0, 0),
		"knee_r": rig.knee_pole("r"), "knee_l": rig.knee_pole("l"),
	}, p)


# --- Locomoção -------------------------------------------------------------------------

func idle() -> void:
	var inhale := pose({
		"hips": BASE.hips + Vector3(0, 0.01, 0),
		"torso": BASE.torso + Vector3(-2.5, 0, 0),
		"head": BASE.head + Vector3(2, 0, 0),
		"hand_r": BASE.hand_r + Vector3(0, 4, 0),
		"hand_l": BASE.hand_l + Vector3(0, 4, 0),
	})
	gen.make("parada", [[0.0, BASE, "lin"], [0.8, inhale, "inout"], [1.6, BASE, "inout"]], true)


## Trajetória de um pé no ciclo de corrida (ph = fase 0..1): [alvo do tornozelo, inclinação].
func _run_foot(ph: float, side: float) -> Array:
	var contact := 0.32
	var zf := -0.26
	var zb := 0.22
	var x := 0.09 * side
	if ph < contact:
		var s := ph / contact
		return [Vector3(x, 0.078, lerpf(zf, zb, s)), lerpf(10.0, -30.0, s)]
	var s := (ph - contact) / (1.0 - contact)
	var z := lerpf(zb, zf, s * s * (3.0 - 2.0 * s))
	var y := 0.078 + 0.30 * sin(PI * pow(s, 0.75))
	var pitch := lerpf(-45.0, 12.0, s)
	return [Vector3(x, y, z), pitch]


## Ciclo de corrida gerado por fórmula: 24 chaves por volta, braços opostos às pernas.
func run() -> void:
	var period := 0.36
	var n := 24
	var keys := []
	for i in range(n + 1):
		var ph := float(i % n) / n
		var c := cos(TAU * ph)
		var fr := _run_foot(ph, 1.0)
		var fl := _run_foot(fmod(ph + 0.5, 1.0), -1.0)
		var run_pose := pose({
			"hips": Vector3(0, -0.09 + 0.03 * sin(TAU * 2.0 * (ph - 0.16) - PI / 2.0), 0.0),
			"pelvis": Vector3(-6, 10 * c, 0),
			"torso": Vector3(-18, -16 * c, 0),
			"head": Vector3(16, 5 * c, 0),
			"hand_r": Vector3(-10 + 18 * (0.5 - 0.5 * c), -85 - 45 * c, 0.6),
			"hand_l": Vector3(10 - 18 * (0.5 + 0.5 * c), -85 + 45 * c, 0.6),
			"elbow_r": Vector3(0.3, 0.2, 1), "elbow_l": Vector3(-0.3, 0.2, 1),
			"foot_r": fr[0], "foot_rot_r": Vector3(fr[1], 0, 0),
			"foot_l": fl[0], "foot_rot_l": Vector3(fl[1], 0, 0),
		})
		keys.append([float(i) / n * period, run_pose, "lin"])
	gen.make("corrida", keys, true)


func dash() -> void:
	var d := pose({
		"hips": Vector3(0, -0.17, 0.02),
		"pelvis": Vector3(-15, 0, 0),
		"torso": Vector3(-35, 0, 0),
		"head": Vector3(35, 0, 0),
		"hand_r": Vector3(-25, -150, 0.95),
		"hand_l": Vector3(25, -150, 0.95),
		"foot_l": Vector3(-0.11, 0.09, -0.22), "foot_rot_l": Vector3(0, 0, 0),
		"foot_r": Vector3(0.11, 0.18, 0.38), "foot_rot_r": Vector3(-55, 0, 0),
	})
	var d2 := pose({"hips": Vector3(0, -0.15, 0.02), "hand_r": Vector3(-25, -140, 0.95), "hand_l": Vector3(25, -140, 0.95)}, d)
	gen.make("dash", [[0.0, BASE, "lin"], [0.04, d, "out3"], [0.2, d2, "inout"]])


func slide() -> void:
	var s := pose({
		"hips": Vector3(0, -0.40, 0.06),
		"pelvis": Vector3(18, 0, 0),
		"torso": Vector3(12, 0, 0),
		"head": Vector3(-22, 0, 0),
		"foot_r": Vector3(0.09, 0.09, -0.40), "foot_rot_r": Vector3(40, 0, 0), "knee_r": Vector3(0.1, 0.3, -1),
		"foot_l": Vector3(-0.16, 0.06, 0.06), "foot_rot_l": Vector3(-20, 30, 0), "knee_l": Vector3(-1, -0.2, -0.5),
		"hand_l": Vector3(60, -115, 0.95),
		"hand_r": Vector3(-15, -15, 0.85),
	})
	var s2 := pose({"hips": Vector3(0, -0.38, 0.06), "torso": Vector3(8, 0, 0), "hand_r": Vector3(-15, -5, 0.85)}, s)
	gen.make("deslize", [[0.0, BASE, "lin"], [0.07, s, "out3"], [0.5, s2, "inout"]])


func jumps() -> void:
	var stretch := pose({
		"hips": Vector3(0, 0.03, 0),
		"pelvis": Vector3(0, 0, 0), "torso": Vector3(4, 0, 0), "head": Vector3(-4, 0, 0),
		"foot_r": Vector3(0.09, 0.02, 0.06), "foot_rot_r": Vector3(-50, 0, 0),
		"foot_l": Vector3(-0.09, 0.02, 0.06), "foot_rot_l": Vector3(-50, 0, 0),
		"hand_r": Vector3(-20, 55, 0.85), "hand_l": Vector3(20, 50, 0.85),
	})
	var j := pose({
		"hips": Vector3(0, 0.0, 0),
		"pelvis": Vector3(-4, 0, 0), "torso": Vector3(-4, 0, 0), "head": Vector3(6, 0, 0),
		"foot_r": Vector3(0.1, 0.38, -0.14), "foot_rot_r": Vector3(-30, 0, 0),
		"foot_l": Vector3(-0.1, 0.07, 0.14), "foot_rot_l": Vector3(-55, 0, 0),
		"hand_r": Vector3(-25, 35, 0.75), "hand_l": Vector3(30, 5, 0.75),
	})
	var j2 := pose({"foot_r": Vector3(0.1, 0.33, -0.12), "hand_r": Vector3(-30, 25, 0.75)}, j)
	gen.make("pulo", [[0.0, stretch, "lin"], [0.14, j, "out3"], [0.4, j2, "inout"]])

	var tuck := pose({
		"relative": 1.0,
		"hips": Vector3(0, 0.12, 0),
		"foot_r": Vector3(0.1, 0.48, -0.12), "foot_l": Vector3(-0.1, 0.46, -0.10),
		"knee_r": Vector3(0.1, 0.8, -1), "knee_l": Vector3(-0.1, 0.8, -1),
		"foot_rot_r": Vector3(-40, 0, 0), "foot_rot_l": Vector3(-40, 0, 0),
		"torso": Vector3(-30, 0, 0), "head": Vector3(-20, 0, 0),
		"hand_r": Vector3(-10, -60, 0.55), "hand_l": Vector3(10, -60, 0.55),
	})
	var j_rel := pose({"relative": 1.0, "pelvis": Vector3(-364, 0, 0)}, j)
	var j_end := pose({"pelvis": Vector3(-364, 0, 0)}, j)
	gen.make("pulo_duplo", [
		[0.0, j, "lin"],
		[0.06, pose({"pelvis": Vector3(-50, 0, 0)}, tuck), "out"],
		[0.30, pose({"pelvis": Vector3(-320, 0, 0)}, tuck), "lin"],
		[0.40, j_rel, "out"],
		[0.5, j_end, "inout"],
	])

	var f1 := pose({
		"hips": Vector3(0, 0.02, 0),
		"torso": Vector3(4, 0, 0), "head": Vector3(-8, 0, 0), "pelvis": Vector3.ZERO,
		"foot_r": Vector3(0.11, 0.24, -0.12), "foot_rot_r": Vector3(-20, 0, 0),
		"foot_l": Vector3(-0.1, 0.08, 0.1), "foot_rot_l": Vector3(-45, 0, 0),
		"hand_r": Vector3(-80, 0, 0.95), "hand_l": Vector3(75, 8, 0.95),
		"elbow_r": Vector3(0.2, -1, 0.5), "elbow_l": Vector3(-0.2, -1, 0.5),
	})
	var f2 := pose({
		"hand_r": Vector3(-85, 8, 0.95), "hand_l": Vector3(80, 0, 0.95),
		"foot_r": Vector3(0.11, 0.2, -0.08), "foot_l": Vector3(-0.1, 0.11, 0.06),
	}, f1)
	gen.make("queda", [[0.0, f1, "lin"], [0.3, f2, "inout"], [0.6, f1, "inout"]], true)


func landing() -> void:
	var land := pose({
		"hips": Vector3(0, -0.22, 0.03),
		"pelvis": Vector3(-8, -5, 0),
		"torso": Vector3(-25, 5, 0), "head": Vector3(20, 0, 0),
		"foot_r": Vector3(0.16, 0.078, 0.06), "foot_l": Vector3(-0.15, 0.078, -0.06),
		"foot_rot_r": Vector3(0, -20, 0), "foot_rot_l": Vector3(0, 15, 0),
		"hand_r": Vector3(-45, -55, 0.85), "hand_l": Vector3(45, -50, 0.85),
	})
	var land2 := pose({"hips": Vector3(0, -0.26, 0.03), "torso": Vector3(-28, 5, 0)}, land)
	gen.make("pouso", [[0.0, land, "lin"], [0.06, land2, "out"], [0.32, BASE, "inout"]])


# --- Reações ---------------------------------------------------------------------------

func parry() -> void:
	var guard := pose({
		"hips": Vector3(0, -0.12, 0.04),
		"pelvis": Vector3(0, -5, 0), "torso": Vector3(-8, 5, 0), "head": Vector3(-6, 0, 0),
		"hand_r": Vector3(22, 12, 0.5), "hand_l": Vector3(-22, 12, 0.5),
		"elbow_r": Vector3(0.6, -1, 0.2), "elbow_l": Vector3(-0.6, -1, 0.2),
	})
	var guard2 := pose({"hips": Vector3(0, -0.13, 0.05), "hand_r": Vector3(22, 10, 0.5), "hand_l": Vector3(-22, 10, 0.5)}, guard)
	gen.make("aparar", [[0.0, BASE, "lin"], [0.05, guard, "out3"], [0.16, guard2, "lin"], [0.45, BASE, "inout"]])


func hurt() -> void:
	var hit := pose({
		"hips": Vector3(0, -0.06, 0.07),
		"pelvis": Vector3(10, 0, 0), "torso": Vector3(18, 0, 6), "head": Vector3(18, 0, -10),
		"hand_r": Vector3(-60, -15, 0.9), "hand_l": Vector3(55, -5, 0.9),
	})
	var hit2 := pose({"torso": Vector3(22, 0, 8), "head": Vector3(22, 0, -12)}, hit)
	gen.make("dano", [[0.0, BASE, "lin"], [0.04, hit, "out3"], [0.12, hit2, "out"], [0.3, BASE, "inout"]])


func death() -> void:
	var hit := pose({
		"hips": Vector3(0, -0.05, 0.1),
		"pelvis": Vector3(15, 0, 0), "torso": Vector3(25, 0, 8), "head": Vector3(25, 0, -12),
		"hand_r": Vector3(-70, 0, 0.95), "hand_l": Vector3(70, 10, 0.95),
	})
	var kneel := pose({
		"hips": Vector3(0, -0.47, 0.06),
		"pelvis": Vector3(-5, 0, 0), "torso": Vector3(-30, 0, 0), "head": Vector3(-25, 0, 0),
		"foot_r": Vector3(0.12, 0.08, 0.32), "foot_l": Vector3(-0.12, 0.08, 0.30),
		"knee_r": Vector3(0.1, -0.5, -1), "knee_l": Vector3(-0.1, -0.5, -1),
		"foot_rot_r": Vector3(-80, 0, 0), "foot_rot_l": Vector3(-80, 0, 0),
		"hand_r": Vector3(-15, -95, 0.95), "hand_l": Vector3(15, -95, 0.95),
	})
	var kneel2 := pose({"torso": Vector3(-36, 0, 0), "head": Vector3(-30, 0, 0)}, kneel)
	var fallen := pose({
		"hips": Vector3(0, -0.58, -0.18),
		"pelvis": Vector3(-75, 0, 0), "torso": Vector3(-10, 0, 0), "head": Vector3(20, 35, 0),
		"hand_r": Vector3(-50, -40, 0.9), "hand_l": Vector3(45, -50, 0.9),
	}, kneel)
	var fallen2 := pose({"hips": Vector3(0, -0.6, -0.19)}, fallen)
	gen.make("morte", [
		[0.0, BASE, "lin"], [0.06, hit, "out3"], [0.2, pose({"torso": Vector3(28, 0, 10)}, hit), "out"],
		[0.45, kneel, "inout"], [0.6, kneel2, "out"], [0.85, fallen, "in"], [1.0, fallen2, "out"],
	])


# --- Golpes ----------------------------------------------------------------------------

## Golpe padrão: antecipação curta (coil), contato no primeiro quadro ativo, extremo
## (strike) no meio da janela ativa, follow-through (follow) e volta à guarda.
## active_at e recovery_at viram os marcadores "ativo" e "recuperacao" da timeline; o
## PlayerAnimator estica cada trecho até o startup, active e recovery do AttackData.
## contact (padrão: 60% do caminho de coil a strike) é a pose que o hit-stop congela.
func attack(anim_name: String, coil: Dictionary, strike: Dictionary, follow: Dictionary,
		active_at: float, recovery_at: float, length: float, contact = null, start = null, end = null) -> void:
	if start == null:
		start = BASE
	if end == null:
		end = start
	if contact == null:
		contact = mix(coil, strike, 0.6)
	gen.make(anim_name, [
		[0.0, start, "lin"],
		[active_at * 0.55, coil, "out"],
		[active_at, contact, "in"],
		[active_at + (recovery_at - active_at) * 0.5, strike, "out"],
		[recovery_at, follow, "out"],
		[recovery_at + (length - recovery_at) * 0.35, mix(follow, end, 0.25), "out"],
		[length, end, "inout"],
	], false, {"ativo": active_at, "recuperacao": recovery_at})


## Mesmo golpe espelhado (outra mão). poses = [coil, strike, follow].
func attack_mirror(anim_name: String, poses: Array, active_at: float, recovery_at: float, length: float) -> void:
	attack(anim_name, mirror(poses[0]), mirror(poses[1]), mirror(poses[2]), active_at, recovery_at, length)


## Mesmo golpe com as pernas recolhidas, no ar. poses = [coil, strike, follow].
func attack_air(anim_name: String, poses: Array, active_at: float, recovery_at: float, length: float) -> void:
	attack(anim_name, air(poses[0]), air(poses[1]), air(poses[2]), active_at, recovery_at, length, null, AIR)


func blades() -> void:
	# Corte 1: lâmina direita, horizontal, da direita para a esquerda.
	var c1_coil := pose({
		"hips": Vector3(0, -0.10, 0.04),
		"pelvis": Vector3(0, -35, 0), "torso": Vector3(-2, -30, 0), "head": Vector3(-3, 45, 0),
		"hand_r": Vector3(-140, 15, 0.9), "hand_l": Vector3(30, -15, 0.6),
	})
	var c1_strike := pose({
		"hips": Vector3(0, -0.17, -0.07),
		"pelvis": Vector3(-6, 22, 0), "torso": Vector3(-18, 35, 0), "head": Vector3(8, -40, 0),
		"hand_r": Vector3(75, -10, 1.0), "hand_l": Vector3(-35, -45, 0.75),
		"foot_l": Vector3(-0.13, 0.078, -0.27), "foot_rot_l": Vector3(0, 20, 0),
		"foot_r": Vector3(0.15, 0.09, 0.17), "foot_rot_r": Vector3(-15, -25, 0),
	})
	var c1_follow := pose({"hand_r": Vector3(100, -18, 0.95), "torso": Vector3(-18, 42, 0)}, c1_strike)
	var c1 := [c1_coil, c1_strike, c1_follow]
	attack("corte_1", c1[0], c1[1], c1[2], 0.07, 0.15, 0.33)
	attack_mirror("corte_2", c1, 0.07, 0.15, 0.33)
	attack_air("aereo_corte_1", c1, 0.05, 0.13, 0.29)
	attack_air("aereo_corte_2", [mirror(c1[0]), mirror(c1[1]), mirror(c1[2])], 0.05, 0.13, 0.29)

	# Corte 3: diagonal de cima à direita para baixo à esquerda.
	var c3_coil := pose({
		"hips": Vector3(0, -0.04, 0.03),
		"pelvis": Vector3(0, -25, 0), "torso": Vector3(8, -20, 6), "head": Vector3(-5, 30, 0),
		"hand_r": Vector3(-60, 70, 0.9), "hand_l": Vector3(30, -20, 0.6),
	})
	var c3_strike := pose({
		"hips": Vector3(0, -0.17, -0.02),
		"pelvis": Vector3(0, 15, 0), "torso": Vector3(-30, 20, -4), "head": Vector3(10, -25, 0),
		"hand_r": Vector3(45, -55, 1.0), "hand_l": Vector3(-30, -40, 0.7),
		"foot_l": Vector3(-0.13, 0.078, -0.22), "foot_rot_l": Vector3(0, 20, 0),
	})
	var c3_follow := pose({"hand_r": Vector3(60, -65, 0.95)}, c3_strike)
	var c3 := [c3_coil, c3_strike, c3_follow]
	attack("corte_3", c3[0], c3[1], c3[2], 0.07, 0.15, 0.33)
	attack_air("aereo_corte_3", c3, 0.08, 0.18, 0.43)

	# Tesoura (finalizador): as duas lâminas abrem e cruzam em X.
	var t_coil := pose({
		"hips": Vector3(0, -0.03, 0.04),
		"pelvis": Vector3(0, 0, 0), "torso": Vector3(10, 0, 0), "head": Vector3(-8, 0, 0),
		"hand_r": Vector3(-110, 15, 0.95), "hand_l": Vector3(110, 15, 0.95),
		"foot_r": Vector3(0.15, 0.078, 0.08), "foot_l": Vector3(-0.13, 0.078, -0.05),
	})
	var t_strike := pose({
		"hips": Vector3(0, -0.16, -0.03),
		"pelvis": Vector3(-5, 0, 0), "torso": Vector3(-20, 0, 0), "head": Vector3(12, 0, 0),
		"hand_r": Vector3(30, -5, 1.0), "hand_l": Vector3(-30, 0, 1.0),
		"foot_r": Vector3(0.15, 0.078, 0.14), "foot_l": Vector3(-0.13, 0.078, -0.24),
	})
	var t_follow := pose({"hand_r": Vector3(50, -12, 0.95), "hand_l": Vector3(-50, -6, 0.95)}, t_strike)
	attack("tesoura", t_coil, t_strike, t_follow, 0.1, 0.2, 0.52)

	# Giro do ponteiro (finalizador): volta inteira com as lâminas abertas e um pulinho.
	var g := {"relative": 1.0, "hand_r": Vector3(-95, -5, 1.0), "hand_l": Vector3(95, -5, 1.0),
		"torso": Vector3(-8, 0, 0), "head": Vector3(0, 0, 0)}
	var g_coil := pose({"hips": Vector3(0, -0.12, 0), "pelvis": Vector3(0, -45, 0), "torso": Vector3(-8, -15, 0),
		"head": Vector3(0, 45, 0), "hand_r": Vector3(-80, -10, 1.0), "hand_l": Vector3(100, 0, 0.9)}, pose(g))
	var g_air := pose({"hips": Vector3(0, 0.02, 0), "pelvis": Vector3(0, 250, 0),
		"foot_r": BASE.foot_r + Vector3(0, 0.1, 0), "foot_l": BASE.foot_l + Vector3(0, 0.12, 0)}, pose(g))
	var g_land := pose({"hips": Vector3(0, -0.14, 0), "pelvis": Vector3(0, 345, 0)}, pose(g))
	var g_end := pose({"pelvis": Vector3(0, 348, 0)})
	gen.make("giro", [
		[0.0, BASE, "lin"],
		[0.06, g_coil, "out"],
		[0.10, pose({"pelvis": Vector3(0, 40, 0)}, pose(g)), "in"],
		[0.17, g_air, "lin"],
		[0.24, g_land, "out"],
		[0.34, pose({"pelvis": Vector3(0, 350, 0), "relative": 0.5}, mix(g_land, g_end, 0.3)), "out"],
		[0.56, g_end, "inout"],
	], false, {"ativo": 0.1, "recuperacao": 0.24})

	# Estocada: recolhe a lâmina na cintura e estica tudo para a frente.
	var e_coil := pose({
		"hips": Vector3(0, -0.12, 0.05),
		"pelvis": Vector3(0, -25, 0), "torso": Vector3(2, -20, 0), "head": Vector3(0, 30, 0),
		"hand_r": Vector3(-25, -25, 0.3), "elbow_r": Vector3(0.4, -0.2, 1), "hand_l": Vector3(35, -10, 0.6),
		"foot_r": Vector3(0.15, 0.078, 0.16), "foot_l": Vector3(-0.12, 0.078, -0.08),
	})
	var e_strike := pose({
		"hips": Vector3(0, -0.22, -0.08),
		"pelvis": Vector3(0, 12, 0), "torso": Vector3(-22, 18, 0), "head": Vector3(15, -25, 0),
		"hand_r": Vector3(4, 3, 1.0), "elbow_r": Vector3(0.6, -1, 0), "hand_l": Vector3(60, -70, 0.95),
		"foot_l": Vector3(-0.12, 0.078, -0.32), "foot_rot_l": Vector3(0, 15, 0),
		"foot_r": Vector3(0.15, 0.11, 0.30), "foot_rot_r": Vector3(-30, -20, 0),
	})
	var e_follow := pose({"hips": Vector3(0, -0.23, -0.09)}, e_strike)
	attack("estocada", e_coil, e_strike, e_follow, 0.09, 0.17, 0.37)

	# Pesado: as duas lâminas sobem juntas e descem com o corpo todo.
	var h_coil := pose({
		"hips": Vector3(0, 0.0, 0.04),
		"pelvis": Vector3(8, 0, 0), "torso": Vector3(14, 0, 0), "head": Vector3(-12, 0, 0),
		"hand_r": Vector3(-15, 80, 0.85), "hand_l": Vector3(15, 80, 0.85),
		"foot_r": Vector3(0.15, 0.12, 0.1), "foot_l": Vector3(-0.13, 0.12, -0.06),
		"foot_rot_r": Vector3(-25, -20, 0), "foot_rot_l": Vector3(-25, 10, 0),
	})
	var h_strike := pose({
		"hips": Vector3(0, -0.24, -0.04),
		"pelvis": Vector3(-12, 0, 0), "torso": Vector3(-35, 0, 0), "head": Vector3(25, 0, 0),
		"hand_r": Vector3(-6, -45, 1.0), "hand_l": Vector3(6, -45, 1.0),
		"foot_r": Vector3(0.17, 0.078, 0.1), "foot_l": Vector3(-0.15, 0.078, -0.16),
	})
	var h_follow := pose({"hand_r": Vector3(-6, -55, 1.0), "hand_l": Vector3(6, -55, 1.0), "torso": Vector3(-40, 0, 0)}, h_strike)
	attack("pesado_duplo", h_coil, h_strike, h_follow, 0.15, 0.25, 0.55)

	# Lançador: agacha e sobe com a lâmina de baixo para cima.
	var u_coil := pose({
		"hips": Vector3(0, -0.25, 0.03),
		"pelvis": Vector3(-10, -20, 0), "torso": Vector3(-25, -15, 0), "head": Vector3(25, 20, 0),
		"hand_r": Vector3(-35, -80, 0.9), "hand_l": Vector3(40, -30, 0.6),
		"foot_r": Vector3(0.15, 0.078, 0.1), "foot_l": Vector3(-0.13, 0.078, -0.12),
	})
	var u_strike := pose({
		"hips": Vector3(0, 0.04, -0.03),
		"pelvis": Vector3(0, 10, 0), "torso": Vector3(8, 15, 0), "head": Vector3(-10, -10, 0),
		"hand_r": Vector3(8, 85, 1.0), "hand_l": Vector3(40, -45, 0.8),
		"foot_r": Vector3(0.11, 0.25, -0.08), "foot_rot_r": Vector3(-20, 0, 0),
		"foot_l": Vector3(-0.12, 0.10, -0.08), "foot_rot_l": Vector3(-35, 10, 0),
	})
	var u_follow := pose({"hand_r": Vector3(12, 88, 0.95)}, u_strike)
	var u := [u_coil, u_strike, u_follow]
	attack("lancador", u[0], u[1], u[2], 0.05, 0.15, 0.4)
	attack_mirror("lancador_esquerdo", u, 0.08, 0.18, 0.48)

	# Batida no chão: sobe as lâminas, mergulha com elas para baixo e crava no chão.
	# A pose do marcador "ativo" fica segura durante o mergulho.
	var s_up := pose({
		"hips": Vector3(0, 0.05, 0), "pelvis": Vector3.ZERO, "torso": Vector3(6, 0, 0), "head": Vector3(-6, 0, 0),
		"hand_r": Vector3(-15, 75, 0.9), "hand_l": Vector3(15, 75, 0.9),
		"foot_r": Vector3(0.1, 0.3, -0.08), "foot_l": Vector3(-0.1, 0.26, 0.0),
		"foot_rot_r": Vector3(-30, 0, 0), "foot_rot_l": Vector3(-30, 0, 0),
	})
	var s_dive := pose({
		"hips": Vector3(0, 0.0, 0), "pelvis": Vector3(-15, 0, 0), "torso": Vector3(-20, 0, 0), "head": Vector3(25, 0, 0),
		"hand_r": Vector3(-10, -65, 1.0), "hand_l": Vector3(10, -65, 1.0),
		"foot_r": Vector3(0.1, 0.34, 0.02), "foot_l": Vector3(-0.1, 0.3, 0.06),
	}, s_up)
	var s_hit := pose({
		"hips": Vector3(0, -0.30, 0), "pelvis": Vector3(-15, 0, 0), "torso": Vector3(-30, 0, 0), "head": Vector3(30, 0, 0),
		"hand_r": Vector3(-12, -80, 1.0), "hand_l": Vector3(12, -80, 1.0),
		"foot_r": Vector3(0.18, 0.078, 0.06), "foot_l": Vector3(-0.17, 0.078, -0.02),
		"foot_rot_r": Vector3(0, -25, 0), "foot_rot_l": Vector3(0, 20, 0),
	})
	var s_hit2 := pose({"hips": Vector3(0, -0.32, 0), "torso": Vector3(-33, 0, 0)}, s_hit)
	gen.make("batida_chao", [
		[0.0, AIR, "lin"],
		[0.07, s_up, "out"],
		[0.12, s_dive, "inout"],
		[0.15, s_hit, "out5"],
		[0.24, s_hit2, "out"],
		[0.49, BASE, "inout"],
	], false, {"ativo": 0.12, "recuperacao": 0.24})


func gauntlets() -> void:
	# Soco 1: direto de direita.
	var p_coil := pose({
		"hips": Vector3(0, -0.10, 0.04),
		"pelvis": Vector3(0, -28, 0), "torso": Vector3(-2, -18, 0), "head": Vector3(-3, 30, 0),
		"hand_r": Vector3(-30, -35, 0.35), "elbow_r": Vector3(0.5, -0.8, 0.5), "hand_l": Vector3(18, -15, 0.45),
	})
	var p_strike := pose({
		"hips": Vector3(0, -0.15, -0.08),
		"pelvis": Vector3(-4, 18, 0), "torso": Vector3(-18, 30, 0), "head": Vector3(10, -38, 0),
		"hand_r": Vector3(4, 2, 1.0), "elbow_r": Vector3(0.6, -1, 0), "hand_l": Vector3(30, -25, 0.4),
		"foot_l": Vector3(-0.13, 0.078, -0.26),
		"foot_r": Vector3(0.15, 0.09, 0.17), "foot_rot_r": Vector3(-15, -25, 0),
	})
	var p_follow := pose({"torso": Vector3(-19, 32, 0)}, p_strike)
	var punch := [p_coil, p_strike, p_follow]
	attack("soco_1", punch[0], punch[1], punch[2], 0.08, 0.15, 0.35)
	attack_mirror("soco_2", punch, 0.08, 0.15, 0.35)
	attack_air("aereo_soco_1", punch, 0.06, 0.14, 0.34)
	attack_air("aereo_soco_2", [mirror(punch[0]), mirror(punch[1]), mirror(punch[2])], 0.1, 0.2, 0.48)

	# Pistão: direto carregado, com o corpo inteiro atrás do punho.
	var k_coil := pose({
		"hips": Vector3(0, -0.17, 0.07),
		"pelvis": Vector3(0, -40, 0), "torso": Vector3(-6, -32, 0), "head": Vector3(0, 55, 0),
		"hand_r": Vector3(-75, -55, 0.45), "elbow_r": Vector3(0.2, -0.2, 1), "hand_l": Vector3(40, -5, 0.65),
		"foot_r": Vector3(0.16, 0.078, 0.16), "foot_l": Vector3(-0.12, 0.078, -0.08),
	})
	var k_strike := pose({
		"hips": Vector3(0, -0.2, -0.1),
		"pelvis": Vector3(0, 25, 0), "torso": Vector3(-22, 30, 0), "head": Vector3(12, -40, 0),
		"hand_r": Vector3(2, 3, 1.0), "elbow_r": Vector3(0.6, -1, 0), "hand_l": Vector3(70, -55, 0.7),
		"foot_l": Vector3(-0.12, 0.078, -0.32), "foot_rot_l": Vector3(0, 15, 0),
		"foot_r": Vector3(0.16, 0.11, 0.30), "foot_rot_r": Vector3(-30, -20, 0),
	})
	var k_follow := pose({"hips": Vector3(0, -0.21, -0.11)}, k_strike)
	attack("pistao", k_coil, k_strike, k_follow, 0.14, 0.22, 0.56)

	# Pistão duplo: os dois punhos juntos.
	var d_coil := pose({
		"hips": Vector3(0, -0.18, 0.06), "pelvis": Vector3.ZERO, "torso": Vector3(5, 0, 0), "head": Vector3(-5, 0, 0),
		"hand_r": Vector3(-20, -60, 0.35), "hand_l": Vector3(20, -60, 0.35),
		"elbow_r": Vector3(0.3, -0.2, 1), "elbow_l": Vector3(-0.3, -0.2, 1),
	})
	var d_strike := pose({
		"hips": Vector3(0, -0.2, -0.1), "pelvis": Vector3.ZERO, "torso": Vector3(-20, 0, 0), "head": Vector3(15, 0, 0),
		"hand_r": Vector3(-6, 0, 1.0), "hand_l": Vector3(6, 0, 1.0),
		"elbow_r": Vector3(0.6, -1, 0), "elbow_l": Vector3(-0.6, -1, 0),
		"foot_l": Vector3(-0.13, 0.078, -0.30), "foot_r": Vector3(0.15, 0.11, 0.28), "foot_rot_r": Vector3(-30, -20, 0),
	})
	attack("pistao_duplo", d_coil, d_strike, pose({"hips": Vector3(0, -0.21, -0.11)}, d_strike), 0.2, 0.32, 0.7)


func special() -> void:
	var coil := pose({
		"hips": Vector3(0, -0.26, 0.02), "pelvis": Vector3(-8, 0, 0), "torso": Vector3(-28, 0, 0), "head": Vector3(-10, 0, 0),
		"hand_r": Vector3(35, -15, 0.45), "hand_l": Vector3(-35, -15, 0.45),
		"elbow_r": Vector3(1, -0.5, 0), "elbow_l": Vector3(-1, -0.5, 0),
		"foot_r": Vector3(0.17, 0.078, 0.06), "foot_l": Vector3(-0.16, 0.078, -0.02),
	})
	var strike := pose({
		"hips": Vector3(0, 0.0, 0.02), "pelvis": Vector3(6, 0, 0), "torso": Vector3(14, 0, 0), "head": Vector3(22, 0, 0),
		"hand_r": Vector3(-85, 40, 1.0), "hand_l": Vector3(85, 40, 1.0),
		"foot_r": Vector3(0.2, 0.1, 0.04), "foot_l": Vector3(-0.2, 0.1, 0.0),
		"foot_rot_r": Vector3(-25, -15, 0), "foot_rot_l": Vector3(-25, 15, 0),
	})
	var follow := pose({"torso": Vector3(16, 0, 0), "hand_r": Vector3(-90, 45, 1.0), "hand_l": Vector3(90, 45, 1.0)}, strike)
	attack("especial", coil, strike, follow, 0.15, 0.3, 0.65, mix(coil, strike, 0.85))
