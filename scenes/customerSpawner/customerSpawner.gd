extends Node


class_name CustomerSpawner


@export var _spawn_positions: Array[Marker2D]	# Store Our Spawn Markers
@export var _customer_sprites: Array[CustomerDataResource]	# Custom Resource Files
# To create a new instance of our customer, we need a ref of our customer scene
@export var _customer_scene: PackedScene
@onready var spawn_timer: Timer = $SpawnTimer
@onready var client_spots: CounterClient = $"../ClientSpots"


func _ready() -> void:
	spawn_customer()


## Instantiate a new custom customer at spawn markers positions
func spawn_customer() -> void:
	var customer: Customer = _customer_scene.instantiate()
	add_child(customer)
	
	# Get random sprites
	var sprite_data: CustomerDataResource = _customer_sprites.pick_random()
	customer.set_sprites(sprite_data)
	
	var random_start_pos: Marker2D = _spawn_positions.pick_random()
	customer.position = random_start_pos.position
	
	if not client_spots.find_free_spot() == -1:
		client_spots.assign_customer(customer)
		customer.move_to_counter()
	else:
		# Play Move Animation
		customer.play_move_animation()
		# Move Customer
		var move_speed: float = randf_range(2.0, 5.0)
		var tween: Tween = create_tween()
		tween.tween_property(
			customer, "position",	# object, property
			customer.position + Vector2.RIGHT * 1350,	#Final_val
			move_speed	# Duration
		)
		tween.finished.connect(customer.destroy)


func _on_spawn_timer_timeout() -> void:
	spawn_customer()
