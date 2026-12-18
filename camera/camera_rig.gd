class_name CameraRig
extends Camera3D
## A única câmera real. Usa o plano da zona de maior prioridade em que a protagonista está
## (ou o plano padrão) e mistura suavemente na troca. O tremor usa h_offset e v_offset:
## a câmera oscila, mas não sai do lugar. O jogador nunca gira a câmera.

@export var default_camera: VirtualCamera
@export var target_smoothing := 8.0
@export var max_shake_offset := 0.35
@export var max_shake_roll := 2.0

var _target: Node3D
var _target_point := Vector3.ZERO
var _current: VirtualCamera
var _from := Transform3D.IDENTITY
var _from_fov := 55.0
var _blend_left := 0.0
var _blend_time := 0.0
var _noise := FastNoiseLite.new()


func _ready() -> void:
	_noise.frequency = 0.3
	make_current.call_deferred()
	_target = get_tree().get_first_node_in_group(&"player") as Node3D
	if _target:
		_target_point = _target.global_position
	_switch_to(_pick_camera(), true)


func _process(delta: float) -> void:
	if not is_instance_valid(_target):
		_target = get_tree().get_first_node_in_group(&"player") as Node3D
		if _target == null:
			return
		_target_point = _target.global_position
	_target_point = _target_point.lerp(_target.global_position, 1.0 - exp(-target_smoothing * delta))
	var best := _pick_camera()
	if best != _current:
		_switch_to(best, false)
	if _current == null:
		return
	var desired := _current.solve(_target_point)
	if _blend_left > 0.0:
		_blend_left = maxf(_blend_left - delta, 0.0)
		var weight := smoothstep(0.0, 1.0, 1.0 - _blend_left / _blend_time)
		global_transform = _from.interpolate_with(desired, weight)
		fov = lerpf(_from_fov, _current.fov, weight)
	else:
		global_transform = desired
		fov = _current.fov
	fov += Juice.fov_offset
	_apply_shake()


func _pick_camera() -> VirtualCamera:
	var best := default_camera
	var best_priority := -1000000
	for zone: CameraZone in get_tree().get_nodes_in_group(&"camera_zones"):
		if zone.camera == null or not is_instance_valid(_target) or not zone.overlaps_body(_target):
			continue
		if zone.camera.priority > best_priority:
			best = zone.camera
			best_priority = zone.camera.priority
	return best


func _switch_to(camera: VirtualCamera, instant: bool) -> void:
	_from = global_transform
	_from_fov = fov - Juice.fov_offset
	_current = camera
	_blend_time = 0.0 if instant or camera == null else camera.blend_time
	_blend_left = _blend_time


func _apply_shake() -> void:
	var strength := Juice.shake_strength()
	if strength <= 0.0:
		h_offset = 0.0
		v_offset = 0.0
		return
	# Tempo real: o tremor continua mesmo durante o hit-stop global.
	var t := Time.get_ticks_msec() * 0.06
	h_offset = _noise.get_noise_2d(t, 0.0) * max_shake_offset * strength
	v_offset = _noise.get_noise_2d(0.0, t) * max_shake_offset * strength
	rotate_object_local(Vector3.BACK, deg_to_rad(_noise.get_noise_2d(t, t) * max_shake_roll * strength))
