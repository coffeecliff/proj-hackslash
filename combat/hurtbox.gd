class_name Hurtbox
extends Area3D
## Área que recebe golpes e repassa para o personagem dono (o nó pai, que implementa take_hit).

## 0 = protagonista, 1 = inimigos. Golpes não acertam o próprio time.
var team := 0


func _ready() -> void:
	collision_layer = Layers.HURTBOX
	collision_mask = 0
	monitoring = false
	monitorable = true


func receive(attack: AttackData, source: Node3D, direction: Vector3) -> bool:
	return get_parent().take_hit(attack, source, direction)
