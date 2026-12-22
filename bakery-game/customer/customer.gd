extends Area2D

@onready var bar: ProgressBar = $Bar

var speed = 150

var entrance 
var food
var table
var spot 
var time = 2
var eating = false
var eaten = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	bar.hide()
	bar.max_value = time
	var counters = []
	for i in get_tree().get_nodes_in_group("counter"):
		if !i.empty:
			counters.append(i)
	if counters != []:
		food = counters.pick_random().current_recipe
	else:
		queue_free()
		return
	var tables = get_tree().get_nodes_in_group("table")
	if tables != []:
		table = tables.pick_random()
		table.filled()
		spot = table.get_node("Spot").global_position
	else:
		queue_free()
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if spot != null:
		var distance = global_position.distance_to(spot)
		var direction = (spot - global_position).normalized()
		global_position += speed * direction * delta
		if distance <= 5:
			if eaten:
				queue_free()
			else:
				start_eating()
	
	if eating:
		time -= delta
		bar.value = time
		if time <= 0:
			spot = entrance
			GameManager.money += food.profit / food.servings
			eating = false
			eaten = true
			table.emptied()
			bar.hide()

func start_eating():
	bar.show()
	spot = null
	eating = true
