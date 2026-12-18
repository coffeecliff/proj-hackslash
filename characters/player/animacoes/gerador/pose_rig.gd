extends RefCounted
## Rig de poses da protagonista: converte poses-chave legíveis em rotações de osso do
## protag.glb, com IK de dois ossos em braços e pernas.
## Espaço de autoria = espaço do nó Facing, em metros: X direita, Y cima, -Z frente.
## Sufixo _r = lado direito dela, _l = lado esquerdo.
##
## Controles de uma pose (todos opcionais; o que faltar vem da pose base):
##   hips: Vector3                 deslocamento da pelve (m)
##   pelvis, torso, head: Vector3  euler em graus, cada um relativo ao anterior
##       x +: inclina para trás · y +: gira para a esquerda · z +: tomba para a esquerda
##   hand_r, hand_l: Vector3(azimute, elevação, extensão) da mão a partir do ombro
##       azimute 0 = frente, + = esquerda · elevação + = cima (abaixo de -90 vai para trás)
##       extensão 0..1 do alcance do braço (1 = braço esticado)
##   elbow_r, elbow_l: Vector3     direção para onde o cotovelo aponta; ZERO = automático
##   wrist_r, wrist_l: Vector3     euler da mão relativo ao antebraço
##   clavicle_r, clavicle_l: Vector3  euler extra da clavícula (ela já sobe sozinha com o braço)
##   foot_r, foot_l: Vector3       alvo do tornozelo (m); no chão, y = 0,078
##   knee_r, knee_l: Vector3       direção para onde o joelho aponta; ZERO = automático
##   foot_rot_r, foot_rot_l: Vector3  euler absoluto do pé (x +: ponta para cima)
##   relative: float 0..1          braços e pernas acompanham o corpo em vez de ficarem
##       presos ao chão (saltos mortais, giros, pernas recolhidas no ar)

const SCALE := 0.16
const PELVIS := "Bone.pelvis"
const TORSO := "Bone.torso"
const HEAD := "Bone.head"
const SIDES := ["r", "l"]
const BONES := {
	"clavicle": {"r": "Bone.clavicle.R", "l": "Bone.clavicle.L"},
	"arm": {"r": "Bone.arm.R", "l": "Bone.arm.L"},
	"forearm": {"r": "Bone.forearm.R", "l": "Bone.forearm.L"},
	"hand": {"r": "Bone.hand.R", "l": "Bone.hand.L"},
	"thigh": {"r": "Bone.thigh.R", "l": "Bone.thigh.L"},
	# O rig da perna direita tem os nomes deslocados: "foot.R" é a canela e "009.R" é o pé.
	"calf": {"r": "Bone.foot.R", "l": "Bone.calf.L"},
	"foot": {"r": "Bone.009.R", "l": "Bone.foot.L"},
}

var R180 := Basis(Vector3.UP, PI)
var names: PackedStringArray = []
var parent := {}
var rest_pos := {}  # posição global de repouso (Facing, m)
var rest_basis := {}  # base global de repouso (Facing)
var rest_local := {}  # Quaternion local de repouso
var rest_pelvis_pos_skel := Vector3.ZERO
var upper_arm_len := {}
var forearm_len := {}
var thigh_len := {}
var shin_len := {}
var REST := {}
var rest_hinge_arm := {}
var rest_hinge_leg := {}


func setup(skel: Skeleton3D) -> void:
	for i in skel.get_bone_count():
		var n := skel.get_bone_name(i)
		names.append(n)
		var g := skel.get_bone_global_rest(i)
		rest_pos[n] = R180 * (g.origin * SCALE)
		rest_basis[n] = R180 * g.basis.orthonormalized()
		var p := skel.get_bone_parent(i)
		parent[n] = skel.get_bone_name(p) if p >= 0 else ""
		rest_local[n] = skel.get_bone_rest(i).basis.get_rotation_quaternion()
	rest_pelvis_pos_skel = skel.get_bone_rest(skel.find_bone(PELVIS)).origin
	for s in SIDES:
		upper_arm_len[s] = rest_pos[BONES.forearm[s]].distance_to(rest_pos[BONES.arm[s]])
		forearm_len[s] = rest_pos[BONES.hand[s]].distance_to(rest_pos[BONES.forearm[s]])
		thigh_len[s] = rest_pos[BONES.calf[s]].distance_to(rest_pos[BONES.thigh[s]])
		shin_len[s] = rest_pos[BONES.foot[s]].distance_to(rest_pos[BONES.calf[s]])
		rest_hinge_arm[s] = two_bone(rest_pos[BONES.arm[s]], rest_pos[BONES.hand[s]], upper_arm_len[s], forearm_len[s], arm_pole(s))[2]
		rest_hinge_leg[s] = two_bone(rest_pos[BONES.thigh[s]], rest_pos[BONES.foot[s]], thigh_len[s], shin_len[s], knee_pole(s))[2]
	REST = _rest_pose()


func side_sign(s: String) -> float:
	return 1.0 if s == "r" else -1.0


func reach(s: String) -> float:
	return upper_arm_len[s] + forearm_len[s]


func _rest_pose() -> Dictionary:
	var p := {
		"hips": Vector3.ZERO, "pelvis": Vector3.ZERO, "torso": Vector3.ZERO, "head": Vector3.ZERO,
		"relative": 0.0,
	}
	for s in SIDES:
		var d: Vector3 = rest_pos[BONES.hand[s]] - rest_pos[BONES.arm[s]]
		p["hand_" + s] = Vector3(rad_to_deg(atan2(-d.x, -d.z)), rad_to_deg(asin(d.normalized().y)), d.length() / reach(s))
		p["elbow_" + s] = Vector3.ZERO
		p["wrist_" + s] = Vector3.ZERO
		p["clavicle_" + s] = Vector3.ZERO
		p["foot_" + s] = rest_pos[BONES.foot[s]]
		p["knee_" + s] = Vector3.ZERO
		p["foot_rot_" + s] = Vector3.ZERO
	return p


static func euler_basis(deg: Vector3) -> Basis:
	return Basis.from_euler(Vector3(deg_to_rad(deg.x), deg_to_rad(deg.y), deg_to_rad(deg.z)))


static func direction(azim: float, elev: float) -> Vector3:
	var a := deg_to_rad(azim)
	var e := deg_to_rad(elev)
	return Vector3(-sin(a) * cos(e), sin(e), -cos(a) * cos(e))


## Base com Y no osso e X no eixo da dobradiça (perpendicular ao plano do membro).
static func hinge_frame(dir: Vector3, hinge: Vector3) -> Basis:
	var y := dir.normalized()
	var x := (hinge - y * hinge.dot(y)).normalized()
	return Basis(x, y, x.cross(y))


static func two_bone(root: Vector3, target: Vector3, a: float, b: float, pole: Vector3) -> Array:
	var d := target - root
	var dist := clampf(d.length(), absf(a - b) + 0.002, a + b - 0.0005)
	var n := d.normalized() if d.length_squared() > 1e-10 else Vector3.DOWN
	var pp := pole - n * pole.dot(n)
	if pp.length_squared() < 1e-8:
		pp = Vector3.BACK - n * n.z
	pp = pp.normalized()
	var cos_a := clampf((a * a + dist * dist - b * b) / (2.0 * a * dist), -1.0, 1.0)
	var ang := acos(cos_a)
	var elbow := root + (n * cos(ang) + pp * sin(ang)) * a
	return [elbow, root + n * dist, n.cross(pp).normalized()]


func arm_pole(s: String) -> Vector3:
	return Vector3(0.5 * side_sign(s), -1.0, 0.6)


func knee_pole(s: String) -> Vector3:
	return Vector3(0.12 * side_sign(s), 0.0, -1.0)


func full(p: Dictionary, base: Dictionary = {}) -> Dictionary:
	var out := REST.duplicate()
	for k in base:
		out[k] = base[k]
	for k in p:
		out[k] = p[k]
	for s in SIDES:
		if out["elbow_" + s] == Vector3.ZERO:
			out["elbow_" + s] = arm_pole(s)
		if out["knee_" + s] == Vector3.ZERO:
			out["knee_" + s] = knee_pole(s)
	return out


## Resolve a pose: devolve {"G": base global por osso (Facing), "P": posição por osso}.
func solve(p: Dictionary) -> Dictionary:
	var G := {}
	var P := {}
	var rel: float = p.relative
	var Dp := euler_basis(p.pelvis)
	P[PELVIS] = rest_pos[PELVIS] + p.hips
	G[PELVIS] = Dp * rest_basis[PELVIS]
	var Dt := Dp * euler_basis(p.torso)
	P[TORSO] = P[PELVIS] + Dp * (rest_pos[TORSO] - rest_pos[PELVIS])
	G[TORSO] = Dt * rest_basis[TORSO]
	P[HEAD] = P[TORSO] + Dt * (rest_pos[HEAD] - rest_pos[TORSO])
	G[HEAD] = Dt * euler_basis(p.head) * rest_basis[HEAD]
	for s in SIDES:
		var sg := side_sign(s)
		var clav: String = BONES.clavicle[s]
		var arm: String = BONES.arm[s]
		var fore: String = BONES.forearm[s]
		var hand: String = BONES.hand[s]
		var h: Vector3 = p["hand_" + s]
		var dir := direction(h.x, h.y)
		dir = dir.lerp(Dt * dir, rel).normalized()
		# Ombro sobe sozinho quando a mão passa da altura do ombro.
		var shrug := clampf((h.y - 10.0) / 80.0, 0.0, 1.0) * 22.0 * sg
		# A clavícula é filha da pelve no rig; aqui ela acompanha o tronco.
		var Dc := Dt * euler_basis(p["clavicle_" + s] + Vector3(0, 0, shrug))
		P[clav] = P[TORSO] + Dt * (rest_pos[clav] - rest_pos[TORSO])
		G[clav] = Dc * rest_basis[clav]
		var S: Vector3 = P[clav] + Dc * (rest_pos[arm] - rest_pos[clav])
		var dist := clampf(h.z, 0.25, 0.999) * reach(s)
		var pole: Vector3 = p["elbow_" + s]
		if pole == Vector3.ZERO:
			pole = arm_pole(s)
		pole = pole.lerp(Dt * pole, rel)
		var ik := two_bone(S, S + dir * dist, upper_arm_len[s], forearm_len[s], pole)
		var E: Vector3 = ik[0]
		var T: Vector3 = ik[1]
		var hinge0: Vector3 = rest_hinge_arm[s]
		var R_up := hinge_frame(E - S, ik[2]) * hinge_frame(rest_pos[fore] - rest_pos[arm], hinge0).inverse()
		var R_lo := hinge_frame(T - E, ik[2]) * hinge_frame(rest_pos[hand] - rest_pos[fore], hinge0).inverse()
		P[arm] = S
		G[arm] = R_up * rest_basis[arm]
		P[fore] = E
		G[fore] = R_lo * rest_basis[fore]
		P[hand] = T
		G[hand] = R_lo * euler_basis(p["wrist_" + s]) * rest_basis[hand]
		# Perna
		var thigh: String = BONES.thigh[s]
		var calf: String = BONES.calf[s]
		var foot: String = BONES.foot[s]
		var Hh: Vector3 = P[PELVIS] + Dp * (rest_pos[thigh] - rest_pos[PELVIS])
		var A: Vector3 = p["foot_" + s]
		A = A.lerp(P[PELVIS] + Dp * (A - rest_pos[PELVIS]), rel)
		var kp: Vector3 = p["knee_" + s]
		if kp == Vector3.ZERO:
			kp = knee_pole(s)
		kp = kp.lerp(Dp * kp, rel)
		var lik := two_bone(Hh, A, thigh_len[s], shin_len[s], kp)
		var K: Vector3 = lik[0]
		var Ae: Vector3 = lik[1]
		var hinge_l0: Vector3 = rest_hinge_leg[s]
		P[thigh] = Hh
		G[thigh] = hinge_frame(K - Hh, lik[2]) * hinge_frame(rest_pos[calf] - rest_pos[thigh], hinge_l0).inverse() * rest_basis[thigh]
		P[calf] = K
		G[calf] = hinge_frame(Ae - K, lik[2]) * hinge_frame(rest_pos[foot] - rest_pos[calf], hinge_l0).inverse() * rest_basis[calf]
		P[foot] = Ae
		var Df := euler_basis(p["foot_rot_" + s])
		var Dfr := Dp * Df
		G[foot] = Basis(Df.get_rotation_quaternion().slerp(Dfr.get_rotation_quaternion(), rel)) * rest_basis[foot]
	return {"G": G, "P": P}


## Rotações locais (Quaternion por osso) e posição da pelve no espaço do esqueleto.
func to_local(sol: Dictionary) -> Dictionary:
	var G: Dictionary = sol.G
	var out := {}
	for n in names:
		var pn: String = parent[n]
		var b: Basis = G[n]
		if pn == "":
			out[n] = (R180.inverse() * b).get_rotation_quaternion()
		else:
			out[n] = (G[pn].inverse() * b).get_rotation_quaternion()
	out["__pelvis_pos"] = R180.inverse() * sol.P[PELVIS] / SCALE
	return out
