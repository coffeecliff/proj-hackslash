class_name PlayerAnimator
extends AnimationPlayer
## Escolhe e avança as animações da protagonista a partir do estado dela. Quem chama tick()
## é a Player, só nos quadros em que ela não está congelada: o hit-stop segura a pose de impacto.
## Golpes esticam a própria timeline para casar com o AttackData: os marcadores "ativo" e
## "recuperacao" da animação caem no começo e no fim da janela ativa do golpe.
## Também prende o modelo da arma atual (WeaponData.hand_model) em cada mão.

## Animação usada quando o golpe não nomeia uma (ou nomeia uma que não existe).
const ATTACK_FALLBACK := {
	AttackData.Kind.GROUND: &"corte_1",
	AttackData.Kind.AIR: &"aereo_corte_1",
	AttackData.Kind.LAUNCHER: &"lancador",
	AttackData.Kind.SLAM: &"batida_chao",
	AttackData.Kind.SPECIAL: &"especial",
}

## Mistura entre animações de movimento (s).
@export var blend_time := 0.12
## Mistura ao entrar num golpe, num dash ou numa reação: curta para a resposta ser imediata.
@export var snap_blend_time := 0.04
## Acima desta velocidade horizontal (m/s) ela corre.
@export var run_threshold := 1.0
@export var right_hand: Node3D
@export var left_hand: Node3D

var _player: Player
var _state := -1
var _state_time := 0.0
var _attack: AttackData
var _was_on_floor := true
## Por arma: os modelos presos às duas mãos.
var _hand_models: Array[Array] = []


func _ready() -> void:
	# Avanço manual: a pose só anda quando a protagonista anda.
	callback_mode_process = ANIMATION_CALLBACK_MODE_PROCESS_MANUAL
	_player = owner as Player
	if _player == null:
		return
	_build_hand_models()
	_player.weapon_changed.connect(_show_weapon)
	_show_weapon(_player.weapon)
	play(&"parada")


func tick(delta: float) -> void:
	var p := _player
	var entered := p.state != _state or p.state_time < _state_time
	_state = p.state
	_state_time = p.state_time
	var on_floor := p.is_on_floor()
	match p.state:
		Player.State.MOVE:
			_tick_move(on_floor)
		Player.State.DASH:
			if entered:
				_restart(&"dash", snap_blend_time)
			speed_scale = _length(&"dash") / maxf(p.dash_time, 0.01)
		Player.State.SLIDE:
			if entered:
				_restart(&"deslize", snap_blend_time)
			speed_scale = 1.0
		Player.State.ATTACK:
			_tick_attack(delta, entered)
		Player.State.PARRY:
			if entered:
				_restart(&"aparar", snap_blend_time)
			speed_scale = _length(&"aparar") / maxf(p.parry_window + p.parry_recovery, 0.01)
		Player.State.HURT:
			if entered:
				_restart(&"dano", snap_blend_time)
			speed_scale = _length(&"dano") / maxf(p.hurt_time, 0.01)
		Player.State.DEAD:
			if entered:
				_restart(&"morte", snap_blend_time)
			speed_scale = 1.0
	_was_on_floor = on_floor
	advance(delta)


## Chamado pela Player no instante do pulo.
func jump(double_jump: bool) -> void:
	_restart(&"pulo_duplo" if double_jump else &"pulo", snap_blend_time)


func _tick_move(on_floor: bool) -> void:
	var p := _player
	var speed := Vector2(p.velocity.x, p.velocity.z).length()
	speed_scale = 1.0
	if on_floor:
		if not _was_on_floor and speed < run_threshold:
			_restart(&"pouso", snap_blend_time)
			return
		if speed > run_threshold:
			_go(&"corrida", blend_time)
			speed_scale = clampf(speed / p.run_speed, 0.6, 1.3)
		elif not (assigned_animation == &"pouso" and is_playing()):
			_go(&"parada", blend_time)
		return
	# No ar: o pulo toca até o fim e segura a pose enquanto ela sobe; depois, queda.
	var jumping := assigned_animation == &"pulo" or assigned_animation == &"pulo_duplo"
	if jumping and (is_playing() or p.velocity.y > 0.0):
		return
	_go(&"queda", 0.2)


func _tick_attack(delta: float, entered: bool) -> void:
	var attack := _player.current_attack
	if attack == null:
		return
	var anim_name := _attack_animation(attack)
	if entered or attack != _attack:
		_attack = attack
		_restart(anim_name, snap_blend_time)
	# A velocidade leva a timeline exatamente ao ponto que o relógio do golpe pede.
	var target := attack_time(get_animation(anim_name), attack, _player.state_time)
	speed_scale = maxf(target - current_animation_position, 0.0) / delta if delta > 0.0 else 0.0


func _attack_animation(attack: AttackData) -> StringName:
	if attack.animation != &"" and has_animation(attack.animation):
		return attack.animation
	return ATTACK_FALLBACK.get(attack.kind, &"corte_1")


## Converte o tempo do golpe (startup, active, recovery) no tempo da animação.
static func attack_time(anim: Animation, attack: AttackData, t: float) -> float:
	if not anim.has_marker(&"ativo"):
		return minf(t / maxf(attack.total_time(), 0.001), 1.0) * anim.length
	var active_at := anim.get_marker_time(&"ativo")
	var recovery_at := anim.get_marker_time(&"recuperacao") if anim.has_marker(&"recuperacao") else active_at
	if t < attack.startup:
		return active_at * t / maxf(attack.startup, 0.001)
	if t < attack.hit_end():
		return lerpf(active_at, recovery_at, (t - attack.startup) / maxf(attack.active, 0.001))
	var w := (t - attack.hit_end()) / maxf(attack.recovery, 0.001)
	return lerpf(recovery_at, anim.length, minf(w, 1.0))


func _go(anim_name: StringName, blend: float) -> void:
	if assigned_animation != anim_name or not is_playing():
		play(anim_name, blend)


func _restart(anim_name: StringName, blend: float) -> void:
	if assigned_animation == anim_name:
		play(anim_name)
		seek(0.0, true)
	else:
		play(anim_name, blend)


func _length(anim_name: StringName) -> float:
	return get_animation(anim_name).length if has_animation(anim_name) else 1.0


func _build_hand_models() -> void:
	# As mãos herdam a escala do modelo importado; o modelo da arma é feito em metros.
	var model := get_node_or_null(root_node) as Node3D
	var model_scale := model.transform.basis.get_scale().x if model else 1.0
	for weapon in _player.weapons:
		var models: Array[Node3D] = []
		for hand: Node3D in [right_hand, left_hand]:
			if weapon and weapon.hand_model and hand:
				var instance: Node3D = weapon.hand_model.instantiate()
				instance.scale = Vector3.ONE / model_scale
				instance.visible = false
				hand.add_child(instance)
				models.append(instance)
		_hand_models.append(models)


func _show_weapon(weapon: WeaponData) -> void:
	var index := _player.weapons.find(weapon)
	for i in _hand_models.size():
		for model: Node3D in _hand_models[i]:
			model.visible = i == index
