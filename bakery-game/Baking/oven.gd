extends Button

@export var recipe_list : Recipe_List

func _ready() -> void:
	pass # Replace with function body.

func _process(delta: float) -> void:
	pass

func _on_pressed() -> void:
	GameManager.show_recipes.emit(recipe_list)
