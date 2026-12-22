extends Sprite2D

@onready var point: Label = $Point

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
