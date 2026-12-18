class_name CameraZone
extends Area3D
## Volume que ativa um plano de câmera enquanto a protagonista está dentro.

@export var camera: VirtualCamera


func _enter_tree() -> void:
	add_to_group(&"camera_zones")


func _ready() -> void:
	collision_layer = Layers.ZONAS_CAMERA
	collision_mask = Layers.PROTAGONISTA
	monitorable = false
	monitoring = true
