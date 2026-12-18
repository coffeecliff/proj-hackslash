class_name AttackData
extends Resource
## Todos os números de um golpe. Ajustar o peso de um golpe é editar este recurso, não código.
## Os valores padrão são a receita de "golpe leve" do documento de visão (seção Game feel).

enum Kind { GROUND, AIR, LAUNCHER, SLAM, SPECIAL }

@export var display_name := "Golpe"
@export var kind := Kind.GROUND
## Animação da protagonista na biblioteca dela. Vazio usa a padrão do tipo de golpe. Os
## marcadores "ativo" e "recuperacao" da animação são esticados até startup e active daqui.
@export var animation := &""

@export_group("Tempo (s)")
@export var startup := 0.07
@export var active := 0.08
@export var recovery := 0.18
## Depois que o golpe termina, o próximo comando ainda continua a sequência por este tempo.
@export var combo_window := 0.35
## Finalizadores só cancelam em dash ou pulo; os outros golpes encadeiam na recuperação.
@export var is_finisher := false

@export_group("Sequência")
@export var next_light: AttackData
@export var next_heavy: AttackData
## Usado quando o jogador espera um pouco antes do próximo leve (leve, pausa, leve, leve).
@export var next_light_after_pause: AttackData

@export_group("Movimento")
## Quanto a protagonista avança durante a antecipação e o golpe ativo (m).
@export var lunge_distance := 0.6
## Velocidade vertical dada a quem ataca no início do golpe (m/s).
@export var self_launch := 0.0

@export_group("Hitbox")
@export var hitbox_size := Vector3(1.8, 1.2, 1.6)
## Posição local da hitbox; z é a distância à frente do personagem.
@export var hitbox_offset := Vector3(0.0, 0.9, 0.9)

@export_group("Efeito no alvo")
@export var damage := 8.0
@export var stun := 8.0
## Velocidade horizontal do recuo (m/s).
@export var knockback := 2.5
## Velocidade vertical dada ao alvo (m/s). Negativa crava o alvo no chão.
@export var launch := 0.0
@export var wall_bounce := false
@export var energy_gain := 4.0

@export_group("Game feel")
@export var hitstop := 0.05
## Pausa o jogo inteiro em vez de só atacante e alvo. Reservado para momentos grandes.
@export var global_hitstop := false
## Amplitude do tremor do modelo do alvo (m).
@export var shake_amount := 0.025
@export var shake_time := 0.1
@export var flash_time := 0.05
@export_range(0.0, 1.0) var camera_trauma := 0.0
@export var fov_kick := 0.0
@export var spark_count := 5
@export var debris_count := 0
@export var impact_light := 0.0
@export_range(0.0, 1.0) var rumble_weak := 0.25
@export_range(0.0, 1.0) var rumble_strong := 0.0
@export var rumble_time := 0.06
@export var swing_sound: AudioStream
@export var hit_sound: AudioStream


func hit_end() -> float:
	return startup + active


func total_time() -> float:
	return startup + active + recovery
