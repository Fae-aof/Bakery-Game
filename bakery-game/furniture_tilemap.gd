extends TileMapLayer

@onready var marker: Sprite2D = $Marker
@onready var click_fx: AudioStreamPlayer2D = $"Click FX"

var tile_dict = {
	201 : preload("res://Baking/oven.tscn"),
	301 : preload("res://Furniture/counter.tscn"),
	401 : preload("res://Furniture/table.tscn")
}

var parent_node
var build_id 
var building = false
var current_furniture = null

func _ready() -> void:
	hide()
	GameManager.connect("building", activate_placing)
	GameManager.connect("remove_tile", remove_tile)
	GameManager.connect("moving", activate_moving)
	GameManager.connect("cancel_placing", disable_placing)
	GameManager.connect("cancel_moving", disable_placing)
	GameManager.connect("add_tile", add_tile)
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
	set_cell(tile_pos, 8, Vector2i(0,0))
	if object_scene:
		var object = object_scene.instantiate()
		var local = map_to_local(tile_pos)
		object.global_position = to_global(local) - Vector2(68 , 66)
		object.tile_pos = tile_pos
		parent_node.add_child(object)


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if GameManager.move_mode_on:
			var pos = marker.position
			var global_pos = to_global(marker.position) - Vector2(68 , 66)
			var map_pos = local_to_map(pos)
			if get_cell_source_id(map_pos) == 9:
				click_fx.play()
				GameManager.move_furniture(global_pos, map_pos)
				set_cell(map_pos, 8, Vector2i(0,0))
				disable_placing()
		if build_id != null:
			var pos = marker.position
			var map_pos = local_to_map(pos)
			if get_cell_source_id(map_pos) == 9:
				set_cell(map_pos, build_id, Vector2i(0, 0))
				click_fx.play()
				GameManager.money -= current_furniture.cost
				replace_tiles()
				disable_placing()

func _process(delta: float) -> void:
	if building:
		var pos = get_global_mouse_position()
		var map_pos = local_to_map(pos)
		show()
		marker.position = map_to_local(map_pos)
	
func activate_placing(furniture : Furniture):
	GameManager.place_mode_on = true
	build_id = furniture.build_id
	current_furniture = furniture
	building = true
	marker.texture = furniture.sprite

func disable_placing():
	build_id = null
	building = false
	current_furniture = null
	hide()
	GameManager.placed.emit()
	GameManager.place_mode_on = false
	GameManager.moving_furniture = null
	GameManager.move_mode_on = false

func remove_tile(tile_pos : Vector2i):
	set_cell(tile_pos, 9, Vector2i(0, 0))

func add_tile(tile_pos : Vector2i, build_id : int):
	set_cell(tile_pos, build_id, Vector2i(0, 0))

func activate_moving(furniture : Furniture):
	click_fx.play()
	current_furniture = furniture
	building = true
	marker.texture = furniture.sprite
