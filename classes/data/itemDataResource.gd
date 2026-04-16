extends Resource
## Our foods to order
class_name ItemDataResource


enum ItemType {
	Coffee,
	Burger,
}

@export var id: String
@export var type: ItemType
@export var sprite: Texture2D

@export_group("Cook")
@export var cook_time: float = 10.0
@export var reduce_percent: float = 0.50	# cook time reduce percent

@export_group("Upgrade")
@export var upgrade_cost: float = 3.0
@export var upgrade_multiplier: float = 1.3

@export_group("Profit")
@export var profit: float = 4.0
@export var profit_multiplier: float = 1.2

@export_category("Levels")
@export var max_level: int = 75

var _current_level: int = 0
