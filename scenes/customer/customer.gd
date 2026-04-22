extends Node2D


class_name Customer

@onready var _body: Sprite2D = $Visuals/Body
@onready var _face: Sprite2D = $Visuals/Face
@onready var _left_hand: Sprite2D = $Visuals/LeftHand
@onready var _right_hand: Sprite2D = $Visuals/RightHand
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var item_box: Control = $ItemBox
@onready var item_image: TextureRect = $ItemBox/TextureRect/ItemImage
@onready var item_label: Label = $ItemBox/TextureRect/ItemLabel

var _request_item: ItemDataResource
var _request_quantity: int = randi_range(1, 3)
var _current_order_status: int

var _counter_spot_pos: Vector2
var _waiting_order: bool = false
var being_served: bool = false


func _process(delta: float) -> void:
	item_label.text = str(_current_order_status)


func _ready() -> void:
	_request_item = GameManager.get_random_item()
	_current_order_status = _request_quantity


func set_sprites(data: CustomerDataResource) -> void:
	_body.texture = data.body
	_face.texture = data.face
	_left_hand.texture = data.hand
	_right_hand.texture = data.hand


func play_move_animation() -> void:
	animation_player.play("move")


func play_idle_animation() -> void:
	animation_player.play("idle")


func move_to_counter() -> void:
	play_move_animation()
	var tween: Tween = create_tween()
	tween.tween_property(
		self, "position",
		Vector2(_counter_spot_pos.x, position.y),
		1.0
	)
	tween.tween_interval(0.2)
	tween.tween_property(
		self, "position",
		_counter_spot_pos, 1.0
	)
	tween.tween_interval(0.2)	# 
	tween.finished.connect(waiting)
	

func waiting() -> void:
	play_idle_animation()
	_waiting_order = true
	SignalHub.emit_on_customer_request(self)	# Signal: I want to be serve!


func set_spot_position(_position: Vector2) -> void:
	_counter_spot_pos = _position


func show_order_ui() -> void:
	item_box.show()
	item_image.texture = _request_item.sprite
	item_label.text = str(_request_quantity)
	

func recieve_order() -> void:
	_current_order_status -= 1
	if _current_order_status <= 0:
		order_completed()


func order_completed() -> void:
	item_box.hide()
	_waiting_order = false
	var counter_leave_pos: float = _counter_spot_pos.y - 200
	var final_pos := Vector2(_counter_spot_pos.x, counter_leave_pos)
	var tween: Tween = create_tween()
	tween.tween_property(self, "position", final_pos, 1.0)
	tween.tween_interval(0.2)
	var end_pos := Vector2(_counter_spot_pos.x + 800, counter_leave_pos)
	tween.tween_property(self, "position", end_pos, 3.0)
	tween.tween_interval(0.2)
	tween.finished.connect(destroy)


func destroy() -> void:
	queue_free()
