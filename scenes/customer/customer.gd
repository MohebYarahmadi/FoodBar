extends Node2D


class_name Customer

@onready var _body: Sprite2D = $Visuals/Body
@onready var _face: Sprite2D = $Visuals/Face
@onready var _left_hand: Sprite2D = $Visuals/LeftHand
@onready var _right_hand: Sprite2D = $Visuals/RightHand
@onready var animation_player: AnimationPlayer = $AnimationPlayer


func set_sprites(data: CustomerDataResource) -> void:
	_body.texture = data.body
	_face.texture = data.face
	_left_hand.texture = data.hand
	_right_hand.texture = data.hand


func play_move_animation() -> void:
	animation_player.play("move")
	

func destroy() -> void:
	queue_free()
