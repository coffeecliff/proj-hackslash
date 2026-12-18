extends Node
## Game feel: hit-stop, tremor por trauma, empurrão de FOV, câmera lenta e vibração.
## Os números de cada impacto vêm do AttackData do golpe.

const TRAUMA_DECAY := 1.5
## Graus por segundo que o FOV leva para voltar depois de um empurrão.
const FOV_RETURN_SPEED := 12.0

## Acessibilidade: 0 desliga, 1 é o padrão.
var shake_scale := 1.0
var flash_scale := 1.0
var rumble_scale := 1.0

var trauma := 0.0
var fov_offset := 0.0

var _hitstop_id := 0


func _process(delta: float) -> void:
	trauma = maxf(trauma - TRAUMA_DECAY * delta, 0.0)
	fov_offset = move_toward(fov_offset, 0.0, FOV_RETURN_SPEED * delta)


func add_trauma(amount: float) -> void:
	trauma = clampf(trauma + amount, 0.0, 1.0)


## O tremor cresce com o quadrado do trauma e decai sozinho.
func shake_strength() -> float:
	return trauma * trauma * shake_scale


func kick_fov(degrees: float) -> void:
	fov_offset = maxf(fov_offset, degrees)


## Pausa o jogo inteiro e, se pedido, segue com câmera lenta. Só para momentos grandes:
## aparar, último inimigo, especial.
func hitstop_global(time: float, slowmo_time := 0.0, slowmo_scale := 0.3) -> void:
	_hitstop_id += 1
	var id := _hitstop_id
	Engine.time_scale = 0.0
	await get_tree().create_timer(time, true, false, true).timeout
	if id != _hitstop_id:
		return
	if slowmo_time > 0.0:
		Engine.time_scale = slowmo_scale
		await get_tree().create_timer(slowmo_time, true, false, true).timeout
		if id != _hitstop_id:
			return
	Engine.time_scale = 1.0


func reset() -> void:
	_hitstop_id += 1
	Engine.time_scale = 1.0
	trauma = 0.0
	fov_offset = 0.0


func rumble(weak: float, strong: float, time: float) -> void:
	if rumble_scale <= 0.0 or time <= 0.0 or (weak <= 0.0 and strong <= 0.0):
		return
	for device in Input.get_connected_joypads():
		Input.start_joy_vibration(device, clampf(weak * rumble_scale, 0.0, 1.0), clampf(strong * rumble_scale, 0.0, 1.0), time)


## Receita de impacto completa: tempo, câmera, controle, som e partículas.
## Flash, tremor e recuo do alvo ficam com o próprio alvo, em take_hit.
func impact(attack: AttackData, attacker: Node3D, target: Node3D, point: Vector3, color := Color(1.0, 0.85, 0.45)) -> void:
	if attack.global_hitstop:
		hitstop_global(attack.hitstop)
	else:
		for body in [attacker, target]:
			if is_instance_valid(body) and body.has_method(&"freeze"):
				body.freeze(attack.hitstop)
	add_trauma(attack.camera_trauma)
	kick_fov(attack.fov_kick)
	rumble(attack.rumble_weak, attack.rumble_strong, attack.rumble_time)
	# O som toca no início da pausa, não no fim.
	Audio.play(attack.hit_sound)
	HitSparks.spawn(target.get_parent(), point, attack.spark_count, color, attack.impact_light, attack.debris_count)
