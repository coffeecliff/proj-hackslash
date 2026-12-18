class_name Hud
extends CanvasLayer
## HUD provisório da Fase 1: vida, energia de vapor, arma, aviso de dano e uma linha de
## depuração para ajustar o game feel. O relógio de latão e a pixel art chegam na Fase 2.

const HEALTH_COLOR := Color(0.85, 0.12, 0.12)
const ENERGY_COLOR := Color(0.2, 0.5, 1.0)
const CONTROLS := "Mover WASD | Leve: clique esq./J | Pesado: clique dir./K | Pulo: Espaço | Dash: Shift | Deslize: Ctrl | Especial: E | Aparar: Q\nTab: trocar arma | F1: resolução do filtro | R: reiniciar | Controle: X leve, Y pesado, A pulo, RT ou analógico direito dash, B deslize, RB especial, LB aparar"

var _player: Player
var _health_bar: ProgressBar
var _energy_bar: ProgressBar
var _weapon_label: Label
var _debug_label: Label
var _message_label: Label
var _vignette: ColorRect
var _message_left := 0.0


func _ready() -> void:
	var root := Control.new()
	root.set_anchors_preset(Control.PRESET_FULL_RECT)
	root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(root)

	_vignette = ColorRect.new()
	_vignette.set_anchors_preset(Control.PRESET_FULL_RECT)
	_vignette.color = Color(0.8, 0.0, 0.0, 0.0)
	_vignette.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(_vignette)

	var panel := VBoxContainer.new()
	panel.position = Vector2(32, 28)
	panel.add_theme_constant_override(&"separation", 8)
	root.add_child(panel)
	_health_bar = _make_bar(HEALTH_COLOR, Vector2(420, 26))
	_energy_bar = _make_bar(ENERGY_COLOR, Vector2(320, 16))
	_weapon_label = _make_label(26)
	panel.add_child(_health_bar)
	panel.add_child(_energy_bar)
	panel.add_child(_weapon_label)

	_debug_label = _make_label(20)
	_debug_label.set_anchors_and_offsets_preset(Control.PRESET_TOP_RIGHT)
	_debug_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	_debug_label.position = Vector2(-640, 28)
	_debug_label.size = Vector2(608, 120)
	root.add_child(_debug_label)

	_message_label = _make_label(34)
	_message_label.set_anchors_and_offsets_preset(Control.PRESET_CENTER_TOP)
	_message_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_message_label.position = Vector2(-400, 120)
	_message_label.size = Vector2(800, 50)
	root.add_child(_message_label)

	var controls := _make_label(18)
	controls.text = CONTROLS
	controls.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_LEFT)
	controls.position = Vector2(32, -80)
	controls.modulate.a = 0.75
	root.add_child(controls)


func _process(delta: float) -> void:
	_vignette.color.a = move_toward(_vignette.color.a, 0.0, delta * 1.5)
	_message_left -= delta
	_message_label.modulate.a = clampf(_message_left, 0.0, 1.0)
	if is_instance_valid(_player):
		var attack := _player.current_attack
		_debug_label.text = "%s  %s\nFPS %d" % [
			Player.State.keys()[_player.state],
			attack.display_name if attack else "",
			Engine.get_frames_per_second(),
		]


func bind(player: Player) -> void:
	_player = player
	player.health_changed.connect(_on_health_changed)
	player.energy_changed.connect(_on_energy_changed)
	player.weapon_changed.connect(_on_weapon_changed)
	player.damaged.connect(_on_damaged)
	_on_health_changed(player.health, player.max_health)
	_on_energy_changed(player.energy, player.max_energy)
	_on_weapon_changed(player.weapon)


func show_message(text: String) -> void:
	_message_label.text = text
	_message_left = 2.0


func _on_health_changed(current: float, maximum: float) -> void:
	_health_bar.max_value = maximum
	_health_bar.value = current


func _on_energy_changed(current: float, maximum: float) -> void:
	_energy_bar.max_value = maximum
	_energy_bar.value = current


func _on_weapon_changed(weapon: WeaponData) -> void:
	_weapon_label.text = weapon.display_name if weapon else ""
	if weapon:
		show_message(weapon.display_name)


func _on_damaged() -> void:
	if Juice.flash_scale > 0.0:
		_vignette.color.a = 0.22


func _make_bar(color: Color, bar_size: Vector2) -> ProgressBar:
	var bar := ProgressBar.new()
	bar.custom_minimum_size = bar_size
	bar.show_percentage = false
	var background := StyleBoxFlat.new()
	background.bg_color = Color(0.05, 0.05, 0.07, 0.8)
	background.border_color = Color(0.75, 0.6, 0.3)
	background.set_border_width_all(2)
	var fill := StyleBoxFlat.new()
	fill.bg_color = color
	bar.add_theme_stylebox_override(&"background", background)
	bar.add_theme_stylebox_override(&"fill", fill)
	return bar


func _make_label(font_size: int) -> Label:
	var label := Label.new()
	label.add_theme_font_size_override(&"font_size", font_size)
	label.add_theme_color_override(&"font_outline_color", Color.BLACK)
	label.add_theme_constant_override(&"outline_size", 6)
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return label
