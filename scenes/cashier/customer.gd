extends Node2D


class_name Customer

@onready var body: Sprite2D = $Visuals/Body
@onready var face: Sprite2D = $Visuals/Face
@onready var left_hand: Sprite2D = $Visuals/LeftHand
@onready var right_hand: Sprite2D = $Visuals/RightHand


func set_sprites(data: CustomerDataResource) -> void:
	body.texture = data.body
	face.texture = data.face
	left_hand.texture = data.hand
	right_hand.texture = data.hand
