extends SceneTree
## Gera a biblioteca de animações da protagonista (protagonista.tres) a partir das poses-chave
## de poses.gd. Cada animação é assada a 60 fps com IK (pés plantados, mãos em arco) e depois
## perde as chaves que a interpolação linear já reproduz.
##
## Rodar da raiz do projeto (o .tres é sobrescrito inteiro; edições feitas nele pelo editor
## se perdem, então ajuste as poses aqui):
##   godot --headless --path . --script res://characters/player/animacoes/gerador/generator.gd
## Para gerar em outro lugar sem tocar na biblioteca do jogo:
##   ... generator.gd -- --out=C:/caminho/previa.tres

const FPS := 60.0
## Tolerâncias da redução de chaves: 0,5° por osso e 1 mm na pelve (em unidades do esqueleto).
const ROT_TOL := 0.0087
const POS_TOL := 0.001 / 0.16
const MODEL := "res://characters/player/protag.glb"
const SKELETON_PATH := "Armature/Skeleton3D:"
const PoseRig := preload("pose_rig.gd")
const Poses := preload("poses.gd")

var rig: PoseRig
var lib := AnimationLibrary.new()
var out_path := "res://characters/player/animacoes/protagonista.tres"


func _initialize() -> void:
	for arg in OS.get_cmdline_user_args():
		if arg.begins_with("--out="):
			out_path = arg.substr(6)
	var scene: Node3D = load(MODEL).instantiate()
	root.add_child(scene)
	rig = PoseRig.new()
	rig.setup(scene.get_node("Armature/Skeleton3D"))
	_check_rest()
	var poses := Poses.new()
	poses.rig = rig
	poses.gen = self
	poses.build()
	_add_reset()
	if out_path.begins_with("res://"):
		DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path(out_path.get_base_dir()))
	var err := ResourceSaver.save(lib, out_path)
	if err == OK:
		print("Gerado ", out_path, " com ", lib.get_animation_list().size(), " animações.")
	else:
		push_error("Falha ao salvar %s: %s" % [out_path, error_string(err)])
	quit(err)


## Confere o rig: a pose de repouso resolvida tem de voltar perto do repouso do modelo.
## Um erro grande aqui quer dizer que o protag.glb mudou de esqueleto.
func _check_rest() -> void:
	var loc := rig.to_local(rig.solve(rig.full({})))
	var worst := 0.0
	var worst_name := ""
	for n in rig.names:
		var e: float = rig.rest_local[n].angle_to(loc[n])
		if e > worst:
			worst = e
			worst_name = n
	if rad_to_deg(worst) > 10.0:
		push_warning("A pose de repouso diverge %.1f° do modelo em %s: o esqueleto mudou?" % [rad_to_deg(worst), worst_name])


static func ease_fn(kind: String, t: float) -> float:
	t = clampf(t, 0.0, 1.0)
	match kind:
		"lin":
			return t
		"in":
			return t * t
		"in3":
			return t * t * t
		"out":
			return 1.0 - (1.0 - t) * (1.0 - t)
		"out3":
			return 1.0 - pow(1.0 - t, 3.0)
		"out5":
			return 1.0 - pow(1.0 - t, 5.0)
		"inout":
			return t * t * (3.0 - 2.0 * t)
		"step":
			return 0.0 if t < 1.0 else 1.0
	return t


static func lerp_pose(a: Dictionary, b: Dictionary, w: float) -> Dictionary:
	var out := {}
	for k in a:
		var va = a[k]
		var vb = b[k]
		if va is Vector3:
			out[k] = va.lerp(vb, w)
		else:
			out[k] = lerpf(va, vb, w)
	return out


## Assa uma animação. keys: Array de [tempo, pose completa, easing até esta chave], com
## easing em lin, in, in3, out, out3, out5, inout ou step. markers: {"ativo": t, "recuperacao": t}.
func make(anim_name: String, keys: Array, loop := false, markers := {}) -> void:
	var a := Animation.new()
	var length: float = keys[-1][0]
	a.length = maxf(length, 1.0 / FPS)
	a.loop_mode = Animation.LOOP_LINEAR if loop else Animation.LOOP_NONE
	var tracks := {}
	for n in rig.names:
		var t := a.add_track(Animation.TYPE_ROTATION_3D)
		a.track_set_path(t, SKELETON_PATH + n)
		a.track_set_interpolation_type(t, Animation.INTERPOLATION_LINEAR)
		tracks[n] = t
	var pos_track := a.add_track(Animation.TYPE_POSITION_3D)
	a.track_set_path(pos_track, SKELETON_PATH + PoseRig.PELVIS)
	a.track_set_interpolation_type(pos_track, Animation.INTERPOLATION_LINEAR)
	var frames := int(ceil(length * FPS - 0.001))
	var times: Array[float] = []
	var samples := {}
	for n in rig.names:
		samples[n] = []
	samples["__pelvis_pos"] = []
	for f in range(frames + 1):
		var t := minf(f / FPS, length)
		times.append(t)
		var loc := rig.to_local(rig.solve(sample(keys, t)))
		for n in samples:
			samples[n].append(loc[n])
	for n in rig.names:
		for i in _reduce(times, samples[n], ROT_TOL, true):
			a.rotation_track_insert_key(tracks[n], times[i], samples[n][i])
	for i in _reduce(times, samples["__pelvis_pos"], POS_TOL, false):
		a.position_track_insert_key(pos_track, times[i], samples["__pelvis_pos"][i])
	for m in markers:
		a.add_marker(StringName(m), markers[m])
	# Ids estáveis no .tres: regenerar não embaralha o diff.
	a.resource_scene_unique_id = anim_name
	if lib.has_animation(anim_name):
		lib.remove_animation(anim_name)
	lib.add_animation(anim_name, a)


## Ramer-Douglas-Peucker no tempo: mantém só as chaves que a interpolação linear não reproduz.
func _reduce(times: Array[float], values: Array, tol: float, rot: bool) -> Array[int]:
	var n := values.size()
	var keep := {0: true, n - 1: true}
	_rdp(times, values, 0, n - 1, tol, rot, keep)
	var out: Array[int] = []
	for i in n:
		if keep.has(i):
			out.append(i)
	return out


func _rdp(times: Array[float], values: Array, from: int, to: int, tol: float, rot: bool, keep: Dictionary) -> void:
	if to - from < 2:
		return
	var worst := -1.0
	var worst_i := -1
	for i in range(from + 1, to):
		var w := (times[i] - times[from]) / maxf(times[to] - times[from], 1e-6)
		var e: float
		if rot:
			e = (values[from] as Quaternion).slerp(values[to], w).angle_to(values[i])
		else:
			e = (values[from] as Vector3).lerp(values[to], w).distance_to(values[i])
		if e > worst:
			worst = e
			worst_i = i
	if worst > tol:
		keep[worst_i] = true
		_rdp(times, values, from, worst_i, tol, rot, keep)
		_rdp(times, values, worst_i, to, tol, rot, keep)


func sample(keys: Array, t: float) -> Dictionary:
	if keys.size() == 1 or t <= keys[0][0]:
		return keys[0][1]
	for i in range(keys.size() - 1):
		var t0: float = keys[i][0]
		var t1: float = keys[i + 1][0]
		if t <= t1:
			var w := ease_fn(keys[i + 1][2], (t - t0) / maxf(t1 - t0, 1e-6))
			return lerp_pose(keys[i][1], keys[i + 1][1], w)
	return keys[-1][1]


## Pose de repouso do modelo, para o editor restaurar a cena ao salvar.
func _add_reset() -> void:
	var a := Animation.new()
	a.length = 0.001
	for n in rig.names:
		var t := a.add_track(Animation.TYPE_ROTATION_3D)
		a.track_set_path(t, SKELETON_PATH + n)
		a.rotation_track_insert_key(t, 0.0, rig.rest_local[n])
	var p := a.add_track(Animation.TYPE_POSITION_3D)
	a.track_set_path(p, SKELETON_PATH + PoseRig.PELVIS)
	a.position_track_insert_key(p, 0.0, rig.rest_pelvis_pos_skel)
	a.resource_scene_unique_id = "RESET"
	lib.add_animation(&"RESET", a)
