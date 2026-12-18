class_name BlobShadow
extends MeshInstance3D
## Sombra redonda sempre visível sob o personagem. Com câmera fixa, ela mostra onde a
## protagonista vai aterrissar.

@export var radius := 0.45
@export var max_distance := 15.0


func _ready() -> void:
	top_level = true
	var disc := CylinderMesh.new()
	disc.top_radius = radius
	disc.bottom_radius = radius
	disc.height = 0.01
	disc.radial_segments = 12
	disc.rings = 0
	var material := StandardMaterial3D.new()
	material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	material.albedo_color = Color(0.0, 0.0, 0.0, 0.45)
	disc.material = material
	mesh = disc
	cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF


func _physics_process(_delta: float) -> void:
	var origin := (get_parent() as Node3D).global_position + Vector3.UP * 0.3
	var query := PhysicsRayQueryParameters3D.create(origin, origin + Vector3.DOWN * max_distance, Layers.MUNDO)
	var hit := get_world_3d().direct_space_state.intersect_ray(query)
	visible = not hit.is_empty()
	if visible:
		var point: Vector3 = hit["position"]
		global_position = point + Vector3.UP * 0.02
		var height := origin.y - point.y
		scale = Vector3.ONE * clampf(1.0 - height / max_distance, 0.4, 1.0)
