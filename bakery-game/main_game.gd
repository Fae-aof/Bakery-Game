extends Node2D

@onready var furniture: TileMapLayer = $Furniture

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var pos = get_local_mouse_position()
		var map_pos = furniture.local_to_map(pos)
		print(furniture.get_cell_source_id(map_pos))
