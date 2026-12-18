class_name WeaponData
extends Resource
## Uma arma é o ponto de partida de cada sequência de golpes. As cadeias seguem pelos
## campos next_* de cada AttackData.

@export var display_name := "Arma"
## Modelo preso a cada mão da protagonista. +Y aponta para a frente da mão, em metros.
@export var hand_model: PackedScene
@export var light_start: AttackData
@export var heavy_start: AttackData
## Golpe que sai do deslize.
@export var launcher: AttackData
@export var air_light_start: AttackData
## Batida contra o chão (golpe pesado no ar).
@export var air_heavy: AttackData
## Gasta energia de vapor.
@export var special: AttackData
