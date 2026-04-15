extends Node2D


class_name Cashier


@onready var animation_player: AnimationPlayer = $AnimationPlayer

@export var _move_speed: float = 50.0


func move_to_customer() -> void:
	# create a tween
	# move
	animation_player.play("move")


func move_to_item_position() -> void:
	# create tween
	# move to item counter pos
	# start cook time
	animation_player.play("idle")
