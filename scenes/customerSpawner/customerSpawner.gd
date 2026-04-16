extends Node


class_name CustomerSpawner


@export var _spawn_positions: Array[Marker2D]	# Store Our Spawn Markers
@export var _customer_sprites: Array[CustomerDataResource]	# Custom Resource Files
# To create a new instance of our customer, we need a ref of our customer scene
@export var _customer_scene: PackedScene
@onready var spawn_timer: Timer = $SpawnTimer


func _ready() -> void:
	spawn_customer()


## Instantiate a new custom customer at spawn markers positions
func spawn_customer() -> void:
	var customer: Customer = _customer_scene.instantiate()
	add_child(customer)
	
	# Get random sprites
	var sprite_data: CustomerDataResource = _customer_sprites.pick_random()
	# Get random spawn pos
	var random_start_pos: Marker2D = _spawn_positions.pick_random()
	
	# Pass to our new instance
	customer.set_sprites(sprite_data)
	# Spawn our new instance
	customer.position = random_start_pos.position
	# Play Move Animation
	customer.play_move_animation()
	
	# Move Customer
	var tween: Tween = create_tween()
	tween.tween_property(
		customer, "position",
		customer.position + Vector2.RIGHT * 1350,
		5.0
	)
	tween.finished.connect(customer.destroy)


func _on_spawn_timer_timeout() -> void:
	spawn_customer()
