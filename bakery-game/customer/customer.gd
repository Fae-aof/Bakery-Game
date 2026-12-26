extends Area2D

@onready var bar: ProgressBar = $Bar
@onready var paid_fx: AudioStreamPlayer2D = $"Paid FX"

var speed = 150

var entrance 
var food
var table
var spot 
var time = 2
var eating = false
var eaten = false

var chinged = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	bar.hide()
	bar.max_value = time
	var counters = []
	for i in get_tree().get_nodes_in_group("counter"):
		if !i.empty:
			counters.append(i)
	var tables = get_tree().get_nodes_in_group("table")
	if tables != [] and counters != []:
		var counter = counters.pick_random()
		food = counter.current_recipe
		counter.taken()
		table = tables.pick_random()
		if is_instance_valid(table):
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
		if time <= 0.3 and !chinged:
			paid_fx.volume_db = randf_range(-13, -12)
			paid_fx.pitch_scale = randf_range(0.986, 1.03)
			paid_fx.play()
			chinged = true
		if time <= 0:
			spot = entrance
			var gain = food.profit / food.servings
			GameManager.money += gain
			eating = false
			eaten = true
			if is_instance_valid(table):
				table.emptied(gain)
			bar.hide()

func start_eating():
	bar.show()
	spot = null
	eating = true
