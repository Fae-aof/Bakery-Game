extends CanvasLayer

@export var recipe_list : Recipe_List
@onready var recipe_slots: HBoxContainer = $"MarginContainer/ScrollContainer/Recipe Slots"

func _ready() -> void:
	GameManager.connect("show_recipes", show_recipes)
	hide()

func show_recipes(list : Recipe_List):
	show()
	var slots = recipe_slots.get_children()
	for i in list.recipes:
		var slot = slots.pop_front()
		slot.recipe_resource = i
		slot.update_info()
	for i in slots:
		i.hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
