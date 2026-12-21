extends Button

signal show_recipes

func _ready() -> void:
	pass # Replace with function body.

func _process(delta: float) -> void:
	pass

func _on_pressed() -> void:
	show_recipes.emit()
