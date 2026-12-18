extends Node
## Cena principal do protótipo. O 3D roda num SubViewport em resolução interna reduzida, com
## o filtro retrô (compressão de cor e dithering) no SubViewportContainer. A interface fica
## por cima, em resolução nativa.

const LEVEL := preload("res://levels/prototipo/greybox_arena.tscn")
## Divisores da janela base de 1920x1080: 3 = 640x360, 2 = 960x540, 1 = nativa sem filtro.
const SHRINK_OPTIONS: Array[int] = [3, 2, 1]
const SHRINK_NAMES: Array[String] = ["Filtro retrô: 640x360", "Filtro retrô: 960x540", "Filtro retrô: desligado (nativa)"]

@onready var _screen: SubViewportContainer = $RetroScreen
@onready var _viewport: SubViewport = $RetroScreen/GameViewport
@onready var _hud: Hud = $HUD

var _shrink_index := 0
var _level: Node


func _ready() -> void:
	_load_level()


func _process(_delta: float) -> void:
	if Input.is_action_just_pressed(&"reiniciar"):
		_load_level()
	if Input.is_action_just_pressed(&"alternar_filtro"):
		_cycle_filter()


func _load_level() -> void:
	Juice.reset()
	AttackTokens.clear()
	if _level:
		_viewport.remove_child(_level)
		_level.queue_free()
	_level = LEVEL.instantiate()
	_viewport.add_child(_level)
	var player := get_tree().get_first_node_in_group(&"player") as Player
	_hud.bind(player)
	player.died.connect(_on_player_died)


func _on_player_died() -> void:
	_hud.show_message("Derrotada")
	await get_tree().create_timer(2.0, true, false, true).timeout
	_load_level()


func _cycle_filter() -> void:
	_shrink_index = (_shrink_index + 1) % SHRINK_OPTIONS.size()
	var shrink := SHRINK_OPTIONS[_shrink_index]
	_screen.stretch_shrink = shrink
	(_screen.material as ShaderMaterial).set_shader_parameter(&"effect_mix", 1.0 if shrink > 1 else 0.0)
	_hud.show_message(SHRINK_NAMES[_shrink_index])
