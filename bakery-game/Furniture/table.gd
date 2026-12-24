extends Sprite2D

@onready var point: Label = $Point

#all furniture
@export var resource : Furniture
var tile_pos

func filled():
	remove_from_group("table")

func emptied(value : int):
	add_to_group("table")
	label_pop(value)

func label_pop(value : int):
	point.show()
	point.position = Vector2(0, -25)
	point.modulate.a = 1
	point.text = "+" + str(value)
	var tweenA = create_tween()
	tweenA.tween_property(point, "position", Vector2(0, -50), 1)
	var tweenB = create_tween()
	tweenB.tween_property(point, "modulate:a", 0.0, 1)
	await get_tree().create_timer(1).timeout
	point.hide()


func _on_button_pressed() -> void:
	if GameManager.build_mode_on:
		if !GameManager.move_mode_on and !GameManager.place_mode_on:
			GameManager.moving.emit(resource)
			GameManager.remove_tile.emit(tile_pos)
			GameManager.moving_furniture = self
			GameManager.move_mode_on = true
			hide()

func reposition(pos : Vector2, new_tile : Vector2i):
	show()
	global_position = pos
	tile_pos = new_tile

func return_back():
	show()
	GameManager.add_tile.emit(tile_pos, 8)
