extends Node
class_name CounterClient

@export var _client_spots: Array[Marker2D]

var _counter: Dictionary[int, Customer] = {
	0: null,
	1: null,
	2: null,
	3: null,
}

func _enter_tree() -> void:
	pass


func _ready() -> void:
	pass


func find_free_spot() -> int:
	for key in _counter:
		if _counter[key] == null:
			return key
	return -1


func assign_customer(customer: Customer) -> void:
	var index: int = find_free_spot()
	if index == -1:
		return
	
	_counter[index] = customer
	var free_counter_spot: Vector2 = _client_spots[index].position
	customer.set_spot_position(free_counter_spot)
