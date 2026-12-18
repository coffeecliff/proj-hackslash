class_name Player
extends CombatBody
## Protagonista em greybox (Fase 1). Máquina de estados num só script enquanto o protótipo
## muda rápido. Valores iniciais da seção Movimentação do documento de visão; todos
## exportados para ajuste no inspetor com o controle na mão.

signal health_changed(current: float, maximum: float)
signal energy_changed(current: float, maximum: float)
signal weapon_changed(weapon: WeaponData)
signal damaged
signal died

enum State { MOVE, DASH, SLIDE, ATTACK, PARRY, HURT, DEAD }

const BUFFERED_ACTIONS: Array[StringName] = [
	&"pulo", &"dash", &"deslize", &"golpe_leve", &"golpe_pesado", &"especial", &"aparar",
]
const ATTACK_COLOR := Color(1.0, 0.85, 0.45)

@export_group("Corrida")
@export var run_speed := 9.0
@export var time_to_max_speed := 0.08
@export var turn_rate := 30.0
@export_range(0.0, 1.0) var air_control := 0.85

@export_group("Pulo")
@export var jump_height := 2.2
@export var time_to_apex := 0.32
@export var fall_gravity_multiplier := 1.7
## Soltar o pulo cedo multiplica a gravidade na subida: pulo curto.
@export var jump_cut_multiplier := 2.5
@export var max_fall_speed := 30.0
@export var coyote_time := 0.1
## Pulo duplo (decisão em aberto; recomendação: pulo duplo agora).
@export var extra_jumps := 1

@export_group("Dash")
@export var dash_distance := 6.0
@export var dash_time := 0.18
@export var dash_invulnerable_time := 0.12
@export var air_dashes := 1

@export_group("Deslize")
@export var slide_time := 0.5
@export var slide_speed := 13.0
@export var slide_end_speed := 7.0
@export var slide_capsule_height := 0.8

@export_group("Combate")
@export var weapons: Array[WeaponData] = []
@export var input_buffer_time := 0.15
## Esperar este tempo depois do golpe ativo leva para a variação com pausa.
@export var pause_combo_delay := 0.3
## Mira suave: o golpe gira para o inimigo mais próximo dentro deste cone (graus) e alcance (m).
@export var soft_aim_cone := 60.0
@export var soft_aim_range := 4.0
@export var air_attacks_per_jump := 4
@export var parry_window := 0.15
@export var parry_recovery := 0.3
@export var special_cost := 50.0

@export_group("Vida")
@export var max_health := 100.0
@export var max_energy := 100.0
@export var hurt_time := 0.3
@export var hurt_invulnerable_time := 0.7
@export var fall_damage := 10.0

@export_group("Sons")
@export var jump_sound: AudioStream
@export var dash_sound: AudioStream
@export var land_sound: AudioStream
@export var parry_sound: AudioStream

var state := State.MOVE
var state_time := 0.0
var health := 0.0
var energy := 0.0
var weapon_index := 0
var respawn_point := Vector3.ZERO

var weapon: WeaponData:
	get:
		return null if weapons.is_empty() else weapons[weapon_index]
var current_attack: AttackData:
	get:
		return _attack
var jump_velocity: float:
	get:
		return 2.0 * jump_height / time_to_apex
var gravity: float:
	get:
		return 2.0 * jump_height / (time_to_apex * time_to_apex)

@onready var _collision: CollisionShape3D = $CollisionShape3D
@onready var _animator: PlayerAnimator = $Facing/Visual/Animacao

var _attack: AttackData
var _last_attack: AttackData
var _combo_left := 0.0
var _combo_idle := 0.0
var _slam_landed := false
var _air_attacks_left := 0
var _buffered := &""
var _buffer_left := 0.0
var _coyote_left := 0.0
var _jumps_left := 0
var _air_dashes_left := 0
var _jump_rising := false
var _invulnerable_left := 0.0
var _move_dir := Vector3.FORWARD
var _stick_ready := true
var _stick_dash_dir := Vector3.ZERO
var _control_input := Vector2.ZERO
var _control_right := Vector3.RIGHT
var _control_forward := Vector3.FORWARD
var _capsule: CapsuleShape3D
var _stand_height := 0.0


func _ready() -> void:
	super()
	add_to_group(&"player")
	_capsule = _collision.shape as CapsuleShape3D
	_stand_height = _capsule.height
	health = max_health
	respawn_point = global_position
	hitbox.hit_landed.connect(_on_hit_landed)


func _physics_process(delta: float) -> void:
	# O buffer lê comandos mesmo durante o hit-stop: nada do que o jogador aperta se perde.
	_read_buffer(delta)
	if Input.is_action_just_pressed(&"trocar_arma"):
		_cycle_weapon()
	if tick_freeze(delta):
		return
	state_time += delta
	_invulnerable_left -= delta
	if state != State.ATTACK:
		_combo_left -= delta
		_combo_idle += delta

	match state:
		State.MOVE:
			_state_move(delta)
		State.DASH:
			_state_dash(delta)
		State.SLIDE:
			_state_slide(delta)
		State.ATTACK:
			_state_attack(delta)
		State.PARRY:
			_state_parry(delta)
		State.HURT:
			_state_hurt(delta)
		State.DEAD:
			_brake(delta, 20.0)
			_apply_gravity(delta)

	var was_on_floor := is_on_floor()
	var fall_speed := -velocity.y
	move_and_slide()
	if is_on_floor():
		_coyote_left = coyote_time
		_jumps_left = extra_jumps
		_air_dashes_left = air_dashes
		_air_attacks_left = air_attacks_per_jump
		if not was_on_floor:
			_on_landed(fall_speed)
	else:
		_coyote_left -= delta
	if global_position.y < -20.0 and state != State.DEAD:
		_fall_out()
	# Fora do hit-stop: congelada, a protagonista segura a pose de impacto.
	_animator.tick(delta)


func is_alive() -> bool:
	return state != State.DEAD


func is_parrying() -> bool:
	return state == State.PARRY and state_time <= parry_window


func add_energy(amount: float) -> void:
	energy = clampf(energy + amount, 0.0, max_energy)
	energy_changed.emit(energy, max_energy)


func take_hit(attack: AttackData, source: Node3D, direction: Vector3) -> bool:
	if state == State.DEAD or _invulnerable_left > 0.0:
		return false
	if is_parrying():
		_parry_success(source)
		return false
	health = maxf(health - attack.damage, 0.0)
	health_changed.emit(health, max_health)
	damaged.emit()
	flash(0.08, Color(1.0, 0.4, 0.35))
	shake(attack.shake_amount, attack.shake_time)
	velocity = direction * attack.knockback
	velocity.y = attack.launch
	_invulnerable_left = hurt_invulnerable_time
	if health <= 0.0:
		_die()
	else:
		_change_state(State.HURT)
	return true


# --- Estados ---------------------------------------------------------------------------

func _state_move(delta: float) -> void:
	_run(_input_direction(), delta)
	_apply_gravity(delta)
	_try_actions()


func _state_dash(delta: float) -> void:
	var speed := dash_distance / dash_time
	velocity = _move_dir * speed
	if state_time >= dash_time:
		velocity = _move_dir * run_speed
		_change_state(State.MOVE)
		return
	# Um golpe pode cortar a segunda metade do dash.
	if state_time >= dash_time * 0.5 and (_peek(&"golpe_leve") or _peek(&"golpe_pesado")):
		_try_attack(_peek(&"golpe_pesado"))


func _state_slide(delta: float) -> void:
	var speed := lerpf(slide_speed, slide_end_speed, clampf(state_time / slide_time, 0.0, 1.0))
	velocity.x = _move_dir.x * speed
	velocity.z = _move_dir.z * speed
	_apply_gravity(delta)
	squash(Vector3(1.1, 0.85, 1.15))
	var can_stand := _can_stand()
	if can_stand and (_peek(&"golpe_leve") or _peek(&"golpe_pesado")):
		_try_attack(false)
		return
	if can_stand and _peek(&"pulo") and _try_jump():
		return
	if not is_on_floor() and state_time > 0.05:
		_change_state(State.MOVE)
		return
	if state_time >= slide_time and can_stand:
		_change_state(State.MOVE)


func _state_attack(delta: float) -> void:
	var attack := _attack
	var hit_end := attack.hit_end()
	var diving := attack.kind == AttackData.Kind.SLAM and not _slam_landed

	if diving:
		velocity.x = 0.0
		velocity.z = 0.0
		if state_time < attack.startup:
			velocity.y = 3.0
		elif is_on_floor():
			_slam_landed = true
			state_time = attack.startup
			squash(Vector3(1.4, 0.6, 1.4))
		else:
			velocity.y = -28.0
			# O relógio do golpe espera até tocar o chão: a janela ativa começa no impacto.
			state_time = minf(state_time, attack.startup)
	else:
		if state_time < hit_end:
			var lunge := forward() * (attack.lunge_distance / hit_end)
			velocity.x = lunge.x
			velocity.z = lunge.z
		else:
			_brake(delta, 60.0)
		var airborne_attack := attack.kind == AttackData.Kind.AIR or attack.kind == AttackData.Kind.SPECIAL
		_apply_gravity(delta, 0.15 if airborne_attack and not is_on_floor() else 1.0)

	var active_now := not diving and state_time >= attack.startup and state_time < hit_end
	if active_now and not hitbox.active:
		hitbox.start(attack)
	elif not active_now and hitbox.active:
		hitbox.stop()
	hitbox.sweep()

	# Cancelamentos: dash cancela tudo; pulo e golpe cancelam a recuperação.
	if _peek(&"dash") and _try_dash():
		return
	if state_time >= hit_end and not diving:
		if attack.kind != AttackData.Kind.AIR and _peek(&"pulo") and _try_jump():
			return
		if not attack.is_finisher:
			if _peek(&"golpe_leve") and _try_attack(false):
				return
			if _peek(&"golpe_pesado") and _try_attack(true):
				return
	if attack.kind == AttackData.Kind.AIR and is_on_floor() and state_time > 0.05:
		_change_state(State.MOVE)
		return
	if state_time >= attack.total_time():
		_change_state(State.MOVE)


func _state_parry(delta: float) -> void:
	_brake(delta, 40.0)
	_apply_gravity(delta)
	if _peek(&"dash") and _try_dash():
		return
	if state_time >= parry_window + parry_recovery:
		_change_state(State.MOVE)


func _state_hurt(delta: float) -> void:
	_brake(delta, 25.0)
	_apply_gravity(delta)
	if state_time >= hurt_time:
		_change_state(State.MOVE)


# --- Ações -----------------------------------------------------------------------------

func _try_actions() -> void:
	if _peek(&"pulo") and _try_jump():
		return
	if _peek(&"dash") and _try_dash():
		return
	if _peek(&"deslize") and is_on_floor():
		_start_slide()
		return
	if _peek(&"golpe_leve") and _try_attack(false):
		return
	if _peek(&"golpe_pesado") and _try_attack(true):
		return
	if _peek(&"especial") and energy >= special_cost and weapon and weapon.special:
		_clear_buffer()
		add_energy(-special_cost)
		_start_attack(weapon.special)
		return
	if _peek(&"aparar"):
		_clear_buffer()
		_change_state(State.PARRY)
		squash(Vector3(1.15, 0.85, 1.15))


func _try_jump() -> bool:
	var double_jump := false
	if is_on_floor() or _coyote_left > 0.0:
		_coyote_left = 0.0
	elif _jumps_left > 0:
		_jumps_left -= 1
		double_jump = true
	else:
		return false
	_clear_buffer()
	_change_state(State.MOVE)
	velocity.y = jump_velocity
	_jump_rising = true
	squash(Vector3(0.8, 1.25, 0.8))
	_animator.jump(double_jump)
	Audio.play(jump_sound, -8.0)
	return true


func _try_dash() -> bool:
	if not is_on_floor():
		if _air_dashes_left <= 0:
			return false
		_air_dashes_left -= 1
	_clear_buffer()
	var direction := _stick_dash_dir if _stick_dash_dir != Vector3.ZERO else _input_direction()
	_stick_dash_dir = Vector3.ZERO
	direction.y = 0.0
	if direction.length_squared() < 0.01:
		direction = forward()
	_change_state(State.DASH)
	_move_dir = direction.normalized()
	face_direction(_move_dir)
	_invulnerable_left = maxf(_invulnerable_left, dash_invulnerable_time)
	# Dash e deslize atravessam inimigos.
	collision_mask &= ~Layers.INIMIGOS
	_jump_rising = false
	squash(Vector3(0.75, 0.8, 1.5))
	Audio.play(dash_sound, -6.0)
	return true


func _start_slide() -> void:
	_clear_buffer()
	var direction := _input_direction()
	direction.y = 0.0
	if direction.length_squared() < 0.01:
		direction = forward()
	_change_state(State.SLIDE)
	_move_dir = direction.normalized()
	face_direction(_move_dir)
	_set_slide_shape(true)
	collision_mask &= ~Layers.INIMIGOS
	Audio.play(dash_sound, -10.0, 0.8)


func _try_attack(heavy: bool) -> bool:
	var attack := _choose_attack(heavy)
	if attack == null:
		return false
	_clear_buffer()
	_start_attack(attack)
	return true


func _choose_attack(heavy: bool) -> AttackData:
	var w := weapon
	if w == null:
		return null
	if state == State.SLIDE:
		return w.launcher
	var previous: AttackData = null
	var idle := 0.0
	if state == State.ATTACK:
		previous = _attack
		idle = state_time - _attack.hit_end()
	elif _combo_left > 0.0:
		previous = _last_attack
		idle = _last_attack.recovery + _combo_idle
	if not is_on_floor():
		if heavy:
			return w.air_heavy
		if _air_attacks_left <= 0:
			return null
		if previous and previous.kind == AttackData.Kind.AIR and previous.next_light:
			return previous.next_light
		return w.air_light_start
	if previous and previous.kind != AttackData.Kind.AIR:
		if heavy and previous.next_heavy:
			return previous.next_heavy
		if not heavy:
			if idle >= pause_combo_delay and previous.next_light_after_pause:
				return previous.next_light_after_pause
			if previous.next_light:
				return previous.next_light
	return w.heavy_start if heavy else w.light_start


func _start_attack(attack: AttackData) -> void:
	_change_state(State.ATTACK)
	_attack = attack
	_slam_landed = false
	if attack.kind == AttackData.Kind.AIR:
		_air_attacks_left -= 1
	_soft_aim()
	velocity.x = 0.0
	velocity.z = 0.0
	if attack.self_launch > 0.0:
		velocity.y = attack.self_launch
	elif not is_on_floor() and attack.kind == AttackData.Kind.AIR:
		velocity.y = maxf(velocity.y, 1.0)
	_jump_rising = false
	squash(Vector3(1.1, 0.9, 1.1))
	Audio.play(attack.swing_sound, -6.0)


## Mira suave: gira para o inimigo mais próximo na direção do analógico. Sem trava de mira.
func _soft_aim() -> void:
	var direction := _input_direction()
	if direction.length_squared() < 0.01:
		direction = forward()
	var half_cone := deg_to_rad(soft_aim_cone * 0.5)
	var best: Node3D = null
	var best_distance := soft_aim_range
	for enemy in get_tree().get_nodes_in_group(&"enemies"):
		if not enemy.is_alive():
			continue
		var offset: Vector3 = enemy.global_position - global_position
		offset.y = 0.0
		var distance := offset.length()
		if distance > best_distance or distance < 0.01:
			continue
		if absf(direction.angle_to(offset)) > half_cone:
			continue
		best = enemy
		best_distance = distance
	face_direction(best.global_position - global_position if best else direction)


func _parry_success(source: Node3D) -> void:
	_change_state(State.MOVE)
	_invulnerable_left = 0.3
	add_energy(25.0)
	flash(0.1)
	Juice.hitstop_global(0.2, 0.5, 0.3)
	Juice.add_trauma(0.45)
	Juice.rumble(0.6, 0.8, 0.25)
	Audio.play(parry_sound)
	if is_instance_valid(source):
		HitSparks.spawn(get_parent(), source.global_position.lerp(global_position, 0.5) + Vector3.UP, 20, Color.WHITE, 5.0)
		if source.has_method(&"parried"):
			source.parried(self)


func _die() -> void:
	_change_state(State.DEAD)
	squash(Vector3(1.2, 0.8, 1.2))
	Juice.hitstop_global(0.15, 1.0, 0.25)
	died.emit()


func _fall_out() -> void:
	global_position = respawn_point
	velocity = Vector3.ZERO
	_change_state(State.MOVE)
	health = maxf(health - fall_damage, 0.0)
	health_changed.emit(health, max_health)
	damaged.emit()
	if health <= 0.0:
		_die()


func _cycle_weapon() -> void:
	if weapons.size() < 2:
		return
	weapon_index = (weapon_index + 1) % weapons.size()
	_last_attack = null
	_combo_left = 0.0
	weapon_changed.emit(weapon)


# --- Auxiliares ------------------------------------------------------------------------

func _change_state(new_state: State) -> void:
	if state == State.SLIDE:
		_set_slide_shape(false)
	if state == State.DASH or state == State.SLIDE:
		collision_mask |= Layers.INIMIGOS
	if state == State.ATTACK and _attack:
		_last_attack = _attack
		_combo_left = _attack.combo_window
		_combo_idle = 0.0
		_attack = null
	hitbox.stop()
	state = new_state
	state_time = 0.0


func _on_hit_landed(target_hurtbox: Hurtbox, attack: AttackData) -> void:
	add_energy(attack.energy_gain)
	var target := target_hurtbox.get_parent() as Node3D
	Juice.impact(attack, self, target, target_hurtbox.global_position.lerp(hitbox.global_position, 0.3), ATTACK_COLOR)


func _on_landed(fall_speed: float) -> void:
	_jump_rising = false
	if fall_speed > 8.0:
		squash(Vector3(1.3, 0.7, 1.3))
		Audio.play(land_sound, -10.0)


func _run(direction: Vector3, delta: float) -> void:
	var accel := run_speed / time_to_max_speed
	if not is_on_floor():
		accel *= air_control
	var horizontal := Vector2(velocity.x, velocity.z).move_toward(Vector2(direction.x, direction.z) * run_speed, accel * delta)
	velocity.x = horizontal.x
	velocity.z = horizontal.y
	face_direction(direction, 1.0 - exp(-turn_rate * delta))


func _brake(delta: float, rate: float) -> void:
	var horizontal := Vector2(velocity.x, velocity.z).move_toward(Vector2.ZERO, rate * delta)
	velocity.x = horizontal.x
	velocity.z = horizontal.y


func _apply_gravity(delta: float, gravity_scale := 1.0) -> void:
	if is_on_floor() and velocity.y <= 0.0:
		return
	var g := gravity * gravity_scale
	if velocity.y < 0.0:
		g *= fall_gravity_multiplier
	elif _jump_rising and not Input.is_action_pressed(&"pulo"):
		g *= jump_cut_multiplier
	velocity.y = maxf(velocity.y - g * delta, -max_fall_speed)
	if velocity.y <= 0.0:
		_jump_rising = false


func _set_slide_shape(sliding: bool) -> void:
	var height := slide_capsule_height if sliding else _stand_height
	_capsule.height = height
	_collision.position.y = height * 0.5


func _can_stand() -> bool:
	var from := global_position + Vector3.UP * 0.2
	var to := global_position + Vector3.UP * (_stand_height + 0.05)
	var query := PhysicsRayQueryParameters3D.create(from, to, Layers.MUNDO)
	return get_world_3d().direct_space_state.intersect_ray(query).is_empty()


func _read_buffer(delta: float) -> void:
	_buffer_left -= delta
	for action in BUFFERED_ACTIONS:
		if Input.is_action_just_pressed(action):
			_buffered = action
			_buffer_left = input_buffer_time
	# Dash pelo analógico direito, como a esquiva de God of War.
	var stick := Input.get_vector(&"esquiva_esquerda", &"esquiva_direita", &"esquiva_frente", &"esquiva_tras")
	if stick.length() > 0.7 and _stick_ready:
		_stick_ready = false
		_stick_dash_dir = _to_world(stick)
		_buffered = &"dash"
		_buffer_left = input_buffer_time
	elif stick.length() < 0.3:
		_stick_ready = true


func _peek(action: StringName) -> bool:
	return _buffer_left > 0.0 and _buffered == action


func _clear_buffer() -> void:
	_buffered = &""
	_buffer_left = 0.0


func _input_direction() -> Vector3:
	var input := Input.get_vector(&"mover_esquerda", &"mover_direita", &"mover_frente", &"mover_tras")
	# Controle estável na troca de câmera: a base antiga vale até o jogador soltar
	# ou mudar bastante a direção do analógico. Sem isso, cada troca de plano vira a protagonista.
	if input.length() < 0.2 or absf(input.angle_to(_control_input)) > deg_to_rad(40.0):
		_refresh_control_basis()
		_control_input = input
	return _to_world(input)


func _to_world(input: Vector2) -> Vector3:
	return (_control_right * input.x - _control_forward * input.y).limit_length(1.0)


func _refresh_control_basis() -> void:
	var camera := get_viewport().get_camera_3d()
	if camera == null:
		return
	var camera_forward := -camera.global_basis.z
	camera_forward.y = 0.0
	if camera_forward.length_squared() < 0.001:
		camera_forward = camera.global_basis.y
		camera_forward.y = 0.0
	_control_forward = camera_forward.normalized()
	_control_right = _control_forward.cross(Vector3.UP)
