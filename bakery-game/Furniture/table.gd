extends Sprite2D

func filled():
	remove_from_group("table")

func emptied():
	add_to_group("table")
