extends Panel

@onready var title: Label = $MarginContainer/VBoxContainer/Title
@onready var cost: Label = $MarginContainer/VBoxContainer/Cost
@onready var earning: Label = $MarginContainer/VBoxContainer/Earning
@onready var xp: Label = $MarginContainer/VBoxContainer/XP
@onready var prep_time: Label = $"MarginContainer/VBoxContainer/Prep Time"


var recipe_resource

func update_info():
	title.text = recipe_resource.name
	cost.text = "Cost: " + str(recipe_resource.cost)
	earning.text = "Earnings: " + str(recipe_resource.profit)
	xp.text = "Xp Gain: " + str(recipe_resource.xp)
	prep_time.text = "Cook Time: " + str(recipe_resource.prep_time)
