extends Node

@export var money = 10
var xp = 0

var selected_oven
var moving_furniture

signal show_recipes

signal building
signal moving
signal placed
signal remove_tile
signal add_tile

signal cancel_placing
signal cancel_moving

var build_mode_on = false
var place_mode_on = false
var move_mode_on = false

func start_baking(recipe : Recipe):
	selected_oven.bake(recipe)

func done_baking(recipe : Recipe):
	var counters = get_tree().get_nodes_in_group("counter")
	for i in counters:
		if i.empty:
			i.display(recipe)
			return true
	return false

func move_furniture(pos : Vector2, new_tile : Vector2i):
	moving_furniture.reposition(pos, new_tile)

func return_furniture():
	moving_furniture.return_back()

func sell_furniture():
	money += floori(moving_furniture.resource.cost * 0.5)
	remove_tile.emit(moving_furniture.tile_pos)
	moving_furniture.queue_free()
	cancel_moving.emit()
	
