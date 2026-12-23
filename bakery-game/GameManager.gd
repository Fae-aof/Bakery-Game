extends Node

@export var money = 100
var selected_oven

signal show_recipes

signal building
signal placed
signal remove_tile
var build_mode_on = false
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
