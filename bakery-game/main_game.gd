extends Node2D

@onready var customer_scene = preload("res://customer/customer.tscn")
@onready var entrance: Marker2D = $Entrance

@onready var furniture: TileMapLayer = $Furniture

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var pos = get_local_mouse_position()
		var map_pos = furniture.local_to_map(pos)


func _on_button_pressed() -> void:
	var customer = customer_scene.instantiate()
	add_child(customer)
	customer.global_position = entrance.global_position
	customer.entrance = entrance.global_position
