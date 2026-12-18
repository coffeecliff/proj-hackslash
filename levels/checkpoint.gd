class_name Checkpoint
extends Area3D
## Atualiza o ponto de retorno da protagonista quando ela passa por aqui.


func _ready() -> void:
	collision_layer = 0
	collision_mask = Layers.PROTAGONISTA
	monitorable = false
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node3D) -> void:
	if body is Player:
		body.respawn_point = global_position
