extends Button

#all furniture
@export var resource : Furniture
var tile_pos

@onready var food: Sprite2D = $Food
@onready var name_label: Label = $Info/VBoxContainer/Name
@onready var servings_label: Label = $Info/VBoxContainer/Servings
@onready var info: Panel = $Info

var empty = true
var current_recipe
var servings 

func display(recipe : Recipe):
	current_recipe = recipe
	food.texture = recipe.sprite
	servings = recipe.servings
	empty = false
	name_label.text = current_recipe.name
	servings_label.text = "servings left: " + str(servings)

func taken():
	servings -= 1
	servings_label.text = "servings left: " + str(servings)
	if servings <= 0:
		empty = true
		current_recipe = null
		food.texture = null
		servings = 0

func _on_pressed() -> void:
	if GameManager.build_mode_on:
		if !GameManager.move_mode_on and !GameManager.place_mode_on:
			GameManager.moving.emit(resource)
			GameManager.remove_tile.emit(tile_pos)
			GameManager.moving_furniture = self
			GameManager.move_mode_on = true
			hide()
	else:
		if !empty:
			info.show()
			await get_tree().create_timer(1).timeout
			info.hide()

func reposition(pos : Vector2, new_tile : Vector2i):
	show()
	global_position = pos
	tile_pos = new_tile

func return_back():
	show()
	GameManager.add_tile.emit(tile_pos, 8)
