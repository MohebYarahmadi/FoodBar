extends Node

class_name PositonMarks

@export var item_marks: Array[Marker2D] = []
@export var mark_points: Dictionary[String, Marker2D] = {}
@export var markers: Dictionary[ItemDataResource.ItemType, Marker2D] = {}


func get_maker_position(index: int) -> Vector2:
	return item_marks[index].position


func get_point_position_by_id(idName: String) -> Vector2:
	return mark_points.find_key(idName).position


func get_marker_position_by_type(typeName: ItemDataResource.ItemType) -> Vector2:
	return markers.find_key(typeName).position
