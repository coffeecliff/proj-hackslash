class_name CombatBody
extends CharacterBody3D
## Base da protagonista e dos inimigos: time, hit-stop local, flash, tremor visual e squash.
## A cena precisa ter Facing (gira para a frente do personagem), Facing/Visual (as malhas),
## Facing/Hitbox e Hurtbox. Tremor e squash mexem só no Visual, nunca no corpo físico.

const NO_TINT := Color(0.0, 0.0, 0.0, 0.0)

## 0 = protagonista, 1 = inimigos.
@export var team := 0

@onready var facing: Node3D = $Facing
@onready var visual: Node3D = $Facing/Visual
@onready var hitbox: Hitbox = $Facing/Hitbox
@onready var hurtbox: Hurtbox = $Hurtbox

var _freeze_left := 0.0
var _flash_left := 0.0
var _flash_color := Color.WHITE
var _tint := NO_TINT
var _shake_left := 0.0
var _shake_duration := 0.0
var _shake_amount := 0.0
var _meshes: Array[MeshInstance3D] = []

static var _overlay_cache := {}


func _ready() -> void:
	hitbox.team = team
	hitbox.body = self
	hurtbox.team = team
	for node in visual.find_children("*", "MeshInstance3D", true, false):
		_meshes.append(node)


func _process(delta: float) -> void:
	if _shake_left > 0.0:
		_shake_left -= delta
		var strength := _shake_amount * clampf(_shake_left / _shake_duration, 0.0, 1.0)
		visual.position = Vector3(randf_range(-1.0, 1.0), randf_range(-0.4, 0.4), randf_range(-1.0, 1.0)) * strength
	else:
		visual.position = Vector3.ZERO
	# Durante o hit-stop a pose de impacto fica segura.
	if not is_frozen():
		visual.scale = visual.scale.lerp(Vector3.ONE, 1.0 - exp(-14.0 * delta))
	if _flash_left > 0.0:
		_flash_left -= delta
		if _flash_left <= 0.0:
			_apply_overlay()


func is_alive() -> bool:
	return true


func freeze(time: float) -> void:
	_freeze_left = maxf(_freeze_left, time)


func is_frozen() -> bool:
	return _freeze_left > 0.0


## Conta o hit-stop. Devolve true enquanto o personagem está congelado.
func tick_freeze(delta: float) -> bool:
	if _freeze_left <= 0.0:
		return false
	_freeze_left -= delta
	return true


func flash(time: float, color := Color.WHITE) -> void:
	if Juice.flash_scale <= 0.0 or time <= 0.0:
		return
	_flash_left = time
	_flash_color = color
	_apply_overlay()


## Cor persistente por cima do modelo (aviso de ataque, atordoamento). NO_TINT limpa.
func set_tint(color: Color) -> void:
	if color == _tint:
		return
	_tint = color
	_apply_overlay()


func shake(amount: float, time: float) -> void:
	if amount <= 0.0 or time <= 0.0:
		return
	_shake_amount = amount
	_shake_duration = time
	_shake_left = time


func squash(target_scale: Vector3) -> void:
	visual.scale = target_scale


func forward() -> Vector3:
	return -facing.global_basis.z


func face_direction(direction: Vector3, weight := 1.0) -> void:
	if Vector2(direction.x, direction.z).length_squared() < 0.0001:
		return
	# Rotação global: o personagem pode estar instanciado já girado na fase.
	facing.global_rotation.y = lerp_angle(facing.global_rotation.y, atan2(-direction.x, -direction.z), weight)


func _apply_overlay() -> void:
	var color := _flash_color if _flash_left > 0.0 else _tint
	var material: Material = _overlay_material(color) if color.a > 0.0 else null
	for mesh in _meshes:
		mesh.material_overlay = material


static func _overlay_material(color: Color) -> StandardMaterial3D:
	var key := color.to_html()
	if not _overlay_cache.has(key):
		var material := StandardMaterial3D.new()
		material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		material.albedo_color = color
		if color.a < 1.0:
			material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		_overlay_cache[key] = material
	return _overlay_cache[key]
