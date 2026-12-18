extends Node3D
## Greybox da Fase 1: praça de treino com boneco e autômatos, ponte com deslize e salto, e uma
## plataforma suspensa com mais autômatos. O último inimigo de cada grupo ganha câmera lenta.

const GROUP_RADIUS := 16.0


func _ready() -> void:
	for enemy: Enemy in get_tree().get_nodes_in_group(&"enemies"):
		enemy.died.connect(_on_enemy_died)


func _on_enemy_died(dead: Enemy) -> void:
	for enemy: Enemy in get_tree().get_nodes_in_group(&"enemies"):
		if enemy.is_alive() and not enemy.immortal and enemy.global_position.distance_to(dead.global_position) < GROUP_RADIUS:
			return
	Juice.hitstop_global(0.2, 0.6, 0.3)
