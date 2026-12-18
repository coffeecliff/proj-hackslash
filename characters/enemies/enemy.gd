class_name Enemy
extends CombatBody
## Inimigo de protótipo (autômato de latão, o "bucha"). Com a IA desligada e imortal, vira o
## boneco de treino. Todo ataque é avisado em ciano antes de acertar.

signal died(enemy: Enemy)

enum State { IDLE, CHASE, CIRCLE, TELEGRAPH, ATTACK, RECOVER, HITSTUN, STUNNED, DEAD }

## Ciano elétrico: ataque que dá para esquivar (proposta do documento de visão).
const WARNING_COLOR := Color(0.2, 0.95, 1.0, 0.6)
const STUN_COLOR := Color(1.0, 0.9, 0.3, 0.45)
const HIT_COLOR := Color(1.0, 0.55, 0.3)
## Golpes com pelo menos este atordoamento contam como pesados: quebram superarmadura e
## servem de finalizador em inimigo atordoado.
const HEAVY_STUN := 15.0

@export var ai_enabled := true
## Boneco de treino: nunca morre e recupera a vida depois de um tempo sem apanhar.
@export var immortal := false
@export var max_health := 60.0
@export var move_speed := 4.0
@export var aggro_range := 11.0
@export var attack_range := 2.0
@export var circle_distance := 4.0
## Aviso antes do golpe: o documento pede de 0,4 a 0,8 s.
@export var telegraph_time := 0.55
@export var recover_time := 0.6
@export var attack: AttackData
@export var stun_threshold := 40.0
@export var stunned_time := 1.5
@export var super_armor := false
@export var weight := 1.0
@export var gravity := 30.0
@export var telegraph_sound: AudioStream
@export var death_sound: AudioStream

var state := State.IDLE
var state_time := 0.0
var health := 0.0

var _stun := 0.0
var _hitstun_left := 0.0
var _wall_bounce := false
var _circle_sign := 1.0
var _token_retry := 0.0
var _since_hit := 0.0
var _player: CombatBody


func _ready() -> void:
	super()
	add_to_group(&"enemies")
	health = max_health
	_circle_sign = 1.0 if randf() < 0.5 else -1.0
	hitbox.hit_landed.connect(_on_hit_landed)


func _physics_process(delta: float) -> void:
	if tick_freeze(delta):
		return
	state_time += delta
	_since_hit += delta
	if immortal and _since_hit > 2.0:
		health = max_health
	if not is_instance_valid(_player):
		_player = get_tree().get_first_node_in_group(&"player") as CombatBody

	match state:
		State.IDLE:
			_brake(delta)
			if _wants_to_fight() and _flat_to_player().length() < aggro_range:
				_set_state(State.CHASE)
		State.CHASE:
			_state_chase(delta)
		State.CIRCLE:
			_state_circle(delta)
		State.TELEGRAPH:
			_brake(delta)
			if state_time < telegraph_time * 0.6:
				face_direction(_flat_to_player(), 1.0 - exp(-12.0 * delta))
			set_tint(WARNING_COLOR if fmod(state_time, 0.12) < 0.08 else NO_TINT)
			if state_time >= telegraph_time:
				_set_state(State.ATTACK)
				Audio.play(attack.swing_sound, -6.0)
		State.ATTACK:
			_state_attack(delta)
		State.RECOVER:
			_brake(delta)
			if state_time >= recover_time:
				_set_state(State.CHASE)
		State.HITSTUN:
			if is_on_floor():
				_brake(delta, 18.0)
			_hitstun_left -= delta
			if _hitstun_left <= 0.0 and is_on_floor():
				_set_state(State.CHASE if ai_enabled else State.IDLE)
		State.STUNNED:
			_brake(delta)
			set_tint(STUN_COLOR if fmod(state_time, 0.2) < 0.1 else NO_TINT)
			if state_time >= stunned_time:
				_stun = 0.0
				_set_state(State.CHASE if ai_enabled else State.IDLE)
		State.DEAD:
			_brake(delta, 4.0)

	_apply_gravity(delta)
	var pre_velocity := velocity
	move_and_slide()
	_check_wall_bounce(pre_velocity)
	if global_position.y < -15.0 and state != State.DEAD:
		_die(Vector3.ZERO)


func is_alive() -> bool:
	return state != State.DEAD


func take_hit(hit: AttackData, _source: Node3D, direction: Vector3) -> bool:
	if state == State.DEAD:
		return false
	_since_hit = 0.0
	var finisher := state == State.STUNNED and hit.stun >= HEAVY_STUN
	health -= hit.damage * (3.0 if finisher else 1.0)
	if immortal:
		health = maxf(health, 1.0)
	flash(hit.flash_time)
	shake(hit.shake_amount, hit.shake_time)
	squash(Vector3(1.25, 0.75, 1.25))
	if finisher:
		Juice.hitstop_global(0.12, 0.4, 0.35)
	if health <= 0.0:
		_die(direction)
		return true
	if super_armor and hit.stun < HEAVY_STUN and (state == State.TELEGRAPH or state == State.ATTACK):
		return true

	# Recuo, lançamento e malabarismo no ar.
	var knockback := hit.knockback * (1.5 if finisher else 1.0) / weight
	velocity.x = direction.x * knockback
	velocity.z = direction.z * knockback
	if hit.launch != 0.0:
		velocity.y = hit.launch
	elif not is_on_floor():
		velocity.y = maxf(velocity.y, 2.0)
	_wall_bounce = hit.wall_bounce
	face_direction(-direction)

	_stun += hit.stun
	if state == State.STUNNED and not finisher:
		return true
	if _stun >= stun_threshold and not finisher:
		_stun = 0.0
		_set_state(State.STUNNED)
	else:
		_set_state(State.HITSTUN)
		_hitstun_left = 0.25 + hit.stun * 0.01
	return true


## Chamado pela protagonista quando ela apara este ataque.
func parried(_by: Node3D) -> void:
	_set_state(State.STUNNED)
	flash(0.15)
	shake(0.1, 0.3)
	velocity = -forward() * 4.0


# --- Estados ---------------------------------------------------------------------------

func _state_chase(delta: float) -> void:
	if not _wants_to_fight():
		_set_state(State.IDLE)
		return
	var to_player := _flat_to_player()
	face_direction(to_player, 1.0 - exp(-10.0 * delta))
	if to_player.length() <= attack_range:
		# Fichas de ataque: sem ficha, o inimigo cerca em vez de atacar.
		if AttackTokens.request(self):
			_set_state(State.TELEGRAPH)
		else:
			_set_state(State.CIRCLE)
	else:
		_walk(to_player.normalized(), delta)


func _state_circle(delta: float) -> void:
	if not _wants_to_fight():
		_set_state(State.IDLE)
		return
	var to_player := _flat_to_player()
	var distance := to_player.length()
	var tangent := to_player.cross(Vector3.UP).normalized() * _circle_sign
	var radial := to_player.normalized() * clampf(distance - circle_distance, -1.0, 1.0)
	_walk((tangent * 0.6 + radial).limit_length(1.0), delta, 0.6)
	face_direction(to_player, 1.0 - exp(-10.0 * delta))
	_token_retry -= delta
	if _token_retry <= 0.0:
		_token_retry = 0.4
		if AttackTokens.request(self):
			_set_state(State.CHASE)


func _state_attack(delta: float) -> void:
	var hit_end := attack.hit_end()
	if state_time < hit_end:
		var lunge := forward() * (attack.lunge_distance / hit_end)
		velocity.x = lunge.x
		velocity.z = lunge.z
	else:
		_brake(delta, 40.0)
	var active_now := state_time >= attack.startup and state_time < hit_end
	if active_now and not hitbox.active:
		hitbox.start(attack)
	elif not active_now and hitbox.active:
		hitbox.stop()
	hitbox.sweep()
	if state_time >= attack.total_time():
		_set_state(State.RECOVER)


# --- Auxiliares ------------------------------------------------------------------------

func _set_state(new_state: State) -> void:
	if state == State.TELEGRAPH or state == State.STUNNED:
		set_tint(NO_TINT)
	if new_state != State.CHASE and new_state != State.TELEGRAPH and new_state != State.ATTACK:
		AttackTokens.release(self)
	if new_state == State.TELEGRAPH:
		Audio.play(telegraph_sound, -4.0)
	hitbox.stop()
	state = new_state
	state_time = 0.0


func _die(direction: Vector3) -> void:
	_set_state(State.DEAD)
	remove_from_group(&"enemies")
	collision_layer = 0
	collision_mask = Layers.MUNDO
	hurtbox.set_deferred(&"monitorable", false)
	velocity = direction * 8.0 + Vector3.UP * 6.0
	Audio.play(death_sound)
	HitSparks.spawn(get_parent(), global_position + Vector3.UP, 16, HIT_COLOR, 3.0, 14)
	died.emit(self)
	var tween := create_tween()
	tween.tween_interval(0.35)
	tween.tween_property(visual, "scale", Vector3.ZERO, 0.2)
	tween.tween_callback(queue_free)


func _on_hit_landed(target_hurtbox: Hurtbox, hit: AttackData) -> void:
	Juice.impact(hit, self, target_hurtbox.get_parent() as Node3D, target_hurtbox.global_position, HIT_COLOR)


func _check_wall_bounce(pre_velocity: Vector3) -> void:
	if not _wall_bounce or state != State.HITSTUN or not is_on_wall():
		return
	var normal := get_wall_normal()
	var horizontal := Vector3(pre_velocity.x, 0.0, pre_velocity.z)
	if horizontal.length() < 4.0 or horizontal.dot(normal) >= 0.0:
		return
	_wall_bounce = false
	var bounced := horizontal.bounce(normal) * 0.6
	velocity.x = bounced.x
	velocity.z = bounced.z
	velocity.y = maxf(velocity.y, 4.0)
	_hitstun_left = maxf(_hitstun_left, 0.4)
	health -= 5.0
	shake(0.06, 0.2)
	squash(Vector3(0.7, 1.2, 0.7))
	Juice.add_trauma(0.25)
	HitSparks.spawn(get_parent(), global_position + Vector3.UP - normal * 0.4, 10, HIT_COLOR, 2.0, 4)
	if health <= 0.0 and not immortal:
		_die(normal)


func _wants_to_fight() -> bool:
	return ai_enabled and is_instance_valid(_player) and _player.is_alive()


func _flat_to_player() -> Vector3:
	if not is_instance_valid(_player):
		return Vector3.ZERO
	var offset := _player.global_position - global_position
	offset.y = 0.0
	return offset


func _walk(direction: Vector3, delta: float, speed_scale := 1.0) -> void:
	var target := direction * move_speed * speed_scale + _separation()
	var horizontal := Vector2(velocity.x, velocity.z).move_toward(Vector2(target.x, target.z), 30.0 * delta)
	velocity.x = horizontal.x
	velocity.z = horizontal.y


## Empurra para longe de outros inimigos próximos, para o grupo não se empilhar.
func _separation() -> Vector3:
	var push := Vector3.ZERO
	for other in get_tree().get_nodes_in_group(&"enemies"):
		if other == self:
			continue
		var offset: Vector3 = global_position - other.global_position
		offset.y = 0.0
		var distance := offset.length()
		if distance > 0.01 and distance < 1.4:
			push += offset / distance * (1.4 - distance) * 3.0
	return push


func _brake(delta: float, rate := 25.0) -> void:
	var horizontal := Vector2(velocity.x, velocity.z).move_toward(Vector2.ZERO, rate * delta)
	velocity.x = horizontal.x
	velocity.z = horizontal.y


func _apply_gravity(delta: float) -> void:
	if is_on_floor() and velocity.y <= 0.0:
		return
	# Apanhando no ar, cai mais devagar: abre espaço para combos aéreos.
	var gravity_scale := 0.6 if state == State.HITSTUN else 1.0
	velocity.y = maxf(velocity.y - gravity * gravity_scale * delta, -30.0)
