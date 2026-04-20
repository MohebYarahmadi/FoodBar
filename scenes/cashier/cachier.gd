extends Node2D


class_name Cashier

const POSITION_MARKS = preload("uid://qaafa2p467me")

@onready var animation_player: AnimationPlayer = $AnimationPlayer

@export var _move_speed: float = 50.0

var _counter_spot_pos: Vector2
var _current_customer: Customer
var _item_request: ItemDataResource
var _item_counter_pos: Vector2


func set_customer(customer: Customer) -> void:
	if customer._waiting_order:
		_current_customer = customer
		customer.being_served = true
		_counter_spot_pos = Vector2(customer.position.x, customer.position.y + 200)
		_item_request = customer._request_item
		# TODO: Need to work on scene referece, this is cashier. make ref correct
		_item_counter_pos = POSITION_MARKS.get_marker_position_by_type(_item_request.type)
		print(_item_counter_pos)
	

func move_to_customer() -> void:
	var tween: Tween = create_tween()
	tween.tween_property(self, "position", _counter_spot_pos, 1.0)
	animation_player.play("move")


func move_to_item_position() -> void:
	#var tween: Tween = create_tween()
	# move to item counter pos
	# start cook time
	animation_player.play("idle")


func take_order() -> void:
	move_to_customer()
	await get_tree().create_timer(1.1).timeout
	_current_customer.show_order_ui()
	move_to_item_position()
	
	
