extends Node

const ITEMS: Array[ItemDataResource] = [
	preload("uid://c53yj2ujkjrlc"),	# Item_burger
	preload("uid://cq1ielvdlm0fv")	# Item_coffee
]


func get_random_item() -> ItemDataResource:
	return ITEMS.pick_random()
