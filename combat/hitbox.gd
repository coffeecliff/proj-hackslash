class_name Hitbox
extends Node3D
## Volume de ataque. Em vez de sinais de Area3D, consulta o espaço físico a cada quadro ativo:
## assim o golpe acerta no mesmo quadro em que liga e respeita o hit-stop do dono, que só
## chama sweep() quando não está congelado.

signal hit_landed(hurtbox: Hurtbox, attack: AttackData)

## Cor do rastro provisório do golpe.
@export var slash_color := Color(1.0, 0.85, 0.45)

var team := 0
var body: Node3D
var active := false
var attack: AttackData

var _shape := BoxShape3D.new()
var _already_hit: Array[Hurtbox] = []
var _slash: MeshInstance3D
var _slash_material := StandardMaterial3D.new()


func _ready() -> void:
	_slash_material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	_slash_material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	_slash_material.albedo_color = slash_color
	_slash = MeshInstance3D.new()
	_slash.mesh = BoxMesh.new()
	_slash.material_override = _slash_material
	_slash.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	_slash.visible = false
	add_child(_slash)


func _process(delta: float) -> void:
	if active or not _slash.visible:
		return
	_slash_material.albedo_color.a -= delta * 8.0
	if _slash_material.albedo_color.a <= 0.0:
		_slash.visible = false


func start(new_attack: AttackData) -> void:
	attack = new_attack
	_shape.size = attack.hitbox_size
	position = Vector3(attack.hitbox_offset.x, attack.hitbox_offset.y, -attack.hitbox_offset.z)
	_already_hit.clear()
	active = true
	# Rastro provisório: uma lâmina de luz achatada do tamanho da área do golpe.
	(_slash.mesh as BoxMesh).size = Vector3(attack.hitbox_size.x, 0.06, attack.hitbox_size.z)
	_slash_material.albedo_color = Color(slash_color, 0.8)
	_slash.visible = true


func stop() -> void:
	active = false


func sweep() -> void:
	if not active:
		return
	var query := PhysicsShapeQueryParameters3D.new()
	query.shape = _shape
	query.transform = global_transform
	query.collide_with_areas = true
	query.collide_with_bodies = false
	query.collision_mask = Layers.HURTBOX
	for result in get_world_3d().direct_space_state.intersect_shape(query, 16):
		var hurtbox := result["collider"] as Hurtbox
		if hurtbox == null or hurtbox.team == team or _already_hit.has(hurtbox):
			continue
		_already_hit.append(hurtbox)
		var direction := -global_basis.z
		direction.y = 0.0
		if hurtbox.receive(attack, body, direction.normalized()):
			hit_landed.emit(hurtbox, attack)
