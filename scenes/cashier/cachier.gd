extends Node2D


class_name Cashier

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var coock_bar: CookBar = $CoockBar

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
		_item_request = customer._request_item	# Get the name of item
		_item_counter_pos = GameManager.get_counter_pos(_item_request.id)
		print(_item_counter_pos)
	

func move_to_customer() -> void:
	var tween: Tween = create_tween()
	tween.tween_property(self, "position", _counter_spot_pos, 1.0)
	animation_player.play("move")


func move_to_item_position() -> void:
	var tween: Tween = create_tween()
	animation_player.play("move")
	tween.tween_property(self, "position", _item_counter_pos, 1.0)
	tween.tween_interval(0.5)
	tween.finished.connect(func(): start_cook_time())


func take_order() -> void:
	move_to_customer()
	await get_tree().create_timer(1.1).timeout
	_current_customer.show_order_ui()
	move_to_item_position()
	
	
func start_cook_time() -> void:
	animation_player.play("idle")
	coock_bar.show()
	coock_bar.cook_item(_item_request.cook_time)
	SignalHub.on_coock_completed.connect(cook_completed)


func cook_completed() -> void:
	coock_bar.hide()
	coock_bar.reset_bar()
	deliver_order()


func deliver_order() -> void:
	print("deliverd")
