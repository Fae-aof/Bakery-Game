extends Sprite2D

@onready var food: Sprite2D = $Food

var empty = true
var recipe
var servings 

func display(recipe : Recipe):
	food.texture = recipe.sprite
	servings = recipe.servings
	empty = false
