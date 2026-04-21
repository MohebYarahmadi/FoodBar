extends Node


var COUNTER_MARKS: Dictionary[String, Vector2] = {
	"Coffee": Vector2(420.0, 1250.0),
	"Burger": Vector2(660.0, 1250.0)
}

#var COUNTER_MARKS: Dictionary[String, Marker2D] = {
	#"Coffee": $CounterMarks/CoffeeMark,
	#"Burger": $CounterMarks/BurgerMark
#}



const ITEMS: Array[ItemDataResource] = [
	preload("uid://c53yj2ujkjrlc"),	# Item_burger
	preload("uid://cq1ielvdlm0fv")	# Item_coffee
]


func get_random_item() -> ItemDataResource:
	return ITEMS.pick_random()


func get_counter_pos(key: String) -> Vector2:
	match key:
		"Coffee":
			return COUNTER_MARKS.get(key)
		"Burger":
			return COUNTER_MARKS.get(key)
	return Vector2.ZERO
