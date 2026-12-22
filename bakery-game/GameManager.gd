extends Node

@export var money = 100
var selected_oven

signal show_recipes

func start_baking(recipe : Recipe):
	selected_oven.bake(recipe)
