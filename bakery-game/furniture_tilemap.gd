extends TileMapLayer

var tile_dict = {
	201 : preload("res://Baking/oven.tscn"),
	301 : preload("res://Furniture/counter.tscn"),
	401 : preload("res://Furniture/table.tscn")
}

var parent_node

func _ready() -> void:
	parent_node = get_parent().get_node("Furniture Parent")
	replace_tiles()

func replace_tiles():
	var tiles = get_used_cells()
	tiles.reverse()
	for tile_pos in tiles:
		var tile_id = get_cell_source_id(tile_pos)
		
		if tile_dict.has(tile_id):
			var scene = tile_dict[tile_id]
			replace_tile_with_object(tile_pos, scene)

func replace_tile_with_object(tile_pos : Vector2, object_scene : PackedScene):
	set_cell(tile_pos, -1)
	if object_scene:
		var object = object_scene.instantiate()
		var local = map_to_local(tile_pos)
		object.global_position = to_global(local) - Vector2(68 , 66)
		parent_node.add_child(object)
