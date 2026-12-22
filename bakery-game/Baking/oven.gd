extends Button

@onready var cooking_bar: ProgressBar = $"Cooking Bar"

@export var recipe_list : Recipe_List

var baking = false
var timer = 0
var current_recipe

func _on_pressed() -> void:
	if !baking:
		GameManager.show_recipes.emit(recipe_list)
		GameManager.selected_oven = self

func bake(recipe : Recipe):
	cooking_bar.show()
	timer = 0
	cooking_bar.max_value = recipe.prep_time * 60
	current_recipe = recipe
	baking = true

func _process(delta: float) -> void:
	timer += delta
	if baking:
		cooking_bar.value = timer
		if cooking_bar.value >= cooking_bar.max_value:
			GameManager.money += current_recipe.profit
			baking = false
			cooking_bar.hide()
