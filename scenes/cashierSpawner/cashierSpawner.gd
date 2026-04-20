extends Node
class_name CashierSpawner

@export var cashier: PackedScene	# What to spawn?
@export var spawn_mark_pos: Marker2D	# Where to spawn?

# Store the list of all Spawned
var _cashier_list: Array[Cashier] = []
#var _free_cachiers: Array[Cashier] = []


func _ready() -> void:
	SignalHub.on_customer_request.connect(serve_customer)	# Subscribe: How want to be serve?
	add_cashier()

# Create
func add_cashier() -> void:
	var new_cashier: Cashier = cashier.instantiate()	# instatiate a new
	add_child(new_cashier)	# added as child for CashierSpawner Node
	new_cashier.position = spawn_mark_pos.position	# modify the position
	_cashier_list.append(new_cashier)	# add to list


#func find_free_cashier(cashiers: Array[Cashier]) -> Array[Cashier]:
	#var list: Array[Cashier]
	#for c in cashiers:
		#if c._current_customer == null:
			#list.append(c)
	#return list


# subscribed to signal
func serve_customer(customer: Customer) -> void:
	# Which cashier free to serve
	var _free_cachiers: Array = _cashier_list.filter(func(x: Cashier): return x._current_customer == null)
	#var _free_cachiers: Array[Cashier] = find_free_cashier(_cashier_list)
	if not _free_cachiers:
		return

	var random_cashier: Cashier = _free_cachiers.pick_random()
	if random_cashier:
		random_cashier.set_customer(customer)		 
		random_cashier.take_order()
