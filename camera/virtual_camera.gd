@tool
class_name VirtualCamera
extends Camera3D
## Um plano de câmera dirigido pela equipe. Posicione e enquadre no editor e use a opção
## "Preview" do Camera3D para ver o plano sem rodar o jogo. Em jogo, a CameraRig mistura
## entre os planos; este nó nunca é a câmera ativa.

## Quanto a câmera desliza junto com a protagonista no chão (0 = parada, 1 = acompanha).
@export_range(0.0, 1.0) var follow_weight := 0.0
## Quanto o deslize acompanha a altura da protagonista.
@export_range(0.0, 1.0) var follow_vertical := 0.0
## Quanto a câmera gira para olhar a protagonista (0 = enquadramento travado).
@export_range(0.0, 1.0) var track_weight := 0.3
## Duração da mistura suave ao entrar neste plano (s). O documento pede de 0,5 a 1,5 s.
@export var blend_time := 0.8
## Entre zonas sobrepostas, vence a maior prioridade.
@export var priority := 0
## Altura do chão deste trecho. O centro do plano é onde a linha de visão cruza essa altura.
@export var ground_height := 0.0

var _home: Transform3D
var _pivot: Vector3


func _ready() -> void:
	if Engine.is_editor_hint():
		return
	current = false
	_home = global_transform
	var look := -_home.basis.z
	if absf(look.y) > 0.01:
		_pivot = _home.origin + look * maxf((ground_height - _home.origin.y) / look.y, 0.0)
	else:
		_pivot = _home.origin + look * 10.0


## Transformação que enquadra o alvo neste plano.
func solve(target: Vector3) -> Transform3D:
	var offset := target - _pivot
	offset = Vector3(offset.x, offset.y * follow_vertical, offset.z) * follow_weight
	var origin := _home.origin + offset
	var basis := _home.basis
	if track_weight > 0.0:
		var look_at_target := Transform3D(Basis.IDENTITY, origin).looking_at(target + Vector3.UP * 0.9, Vector3.UP).basis
		basis = basis.slerp(look_at_target, track_weight)
	return Transform3D(basis, origin)
