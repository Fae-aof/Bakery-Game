extends Button

#all furniture
@export var resource : Furniture
var tile_pos

@onready var cooking_bar: ProgressBar = $"Cooking Bar"
@onready var time_left_label: Label = $"Time Left Label"

@export var recipe_list : Recipe_List

@onready var ding_fx: AudioStreamPlayer2D = $"Ding FX"

var baking = false
var done = false
var timer = 0
var total_time = 0
var current_recipe

func _on_pressed() -> void:
	if GameManager.build_mode_on:
		if !GameManager.move_mode_on and !GameManager.place_mode_on:
			GameManager.moving.emit(resource)
			GameManager.remove_tile.emit(tile_pos)
			GameManager.moving_furniture = self
			GameManager.move_mode_on = true
			hide()
	else:
		if done:
			if GameManager.done_baking(current_recipe):
				GameManager.xp += current_recipe.xp
				baking = false
				cooking_bar.hide()
				time_left_label.hide()
				done = false
			else:
				time_left_label.text = "No empty counters"
		elif !baking:
			GameManager.show_recipes.emit(recipe_list)
			GameManager.selected_oven = self
	
func bake(recipe : Recipe):
	ding_fx.volume_db = randf_range(-2, 0)
	ding_fx.pitch_scale = randf_range(0.98, 1)
	ding_fx.play()
	time_left_label.show()
	cooking_bar.show()
	timer = 0
	total_time = recipe.prep_time 
	cooking_bar.max_value = total_time
	current_recipe = recipe
	baking = true

func _process(delta: float) -> void:
	timer += delta
	if baking:
		cooking_bar.value = timer
		var min = floori((total_time - timer) / 60)
		var sec = roundi(total_time - timer) % 60
		if min > 0:
			time_left_label.text = str(min) + "min " + str(sec) + "s"
		else:
			time_left_label.text = str(sec) + "s"
		if cooking_bar.value >= cooking_bar.max_value:
			ding_fx.volume_db = randf_range(-2, 0)
			ding_fx.pitch_scale = randf_range(1, 1.02)
			ding_fx.play()
			time_left_label.text = "Click to Serve"
			done = true
			baking = false

func reposition(pos : Vector2, new_tile : Vector2i):
	show()
	global_position = pos
	tile_pos = new_tile

func return_back():
	show()
	GameManager.add_tile.emit(tile_pos, 8)
