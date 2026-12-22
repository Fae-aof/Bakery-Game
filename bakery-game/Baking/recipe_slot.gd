extends Panel

@onready var title: Label = $MarginContainer/VBoxContainer/Title
@onready var cost: Label = $MarginContainer/VBoxContainer/Cost
@onready var image: TextureRect = $MarginContainer/VBoxContainer/Image
@onready var earning: Label = $MarginContainer/VBoxContainer/Earning
@onready var xp: Label = $MarginContainer/VBoxContainer/XP
@onready var prep_time: Label = $"MarginContainer/VBoxContainer/Prep Time"
@onready var bake: Button = $MarginContainer/VBoxContainer/Bake


var recipe_resource
signal bake_button_pressed

func update_info():
	title.text = recipe_resource.name
	cost.text = "Cost: " + str(recipe_resource.cost)
	earning.text = "Earnings: " + str(recipe_resource.profit)
	xp.text = "Xp Gain: " + str(recipe_resource.xp)
	prep_time.text = "Cook Time: " + str(recipe_resource.prep_time)
	image.texture = recipe_resource.sprite
	if GameManager.money < recipe_resource.cost:
		bake.disabled = true
	else:
		bake.disabled = false


func _on_bake_pressed() -> void:
	if GameManager.money >= recipe_resource.cost:
		GameManager.money -= recipe_resource.cost
		GameManager.start_baking(recipe_resource)
		bake_button_pressed.emit()
