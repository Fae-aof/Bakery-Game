extends Sprite2D

@onready var food: Sprite2D = $Food

var empty = true
var current_recipe
var servings 

func display(recipe : Recipe):
	current_recipe = recipe
	food.texture = recipe.sprite
	servings = recipe.servings
	empty = false
