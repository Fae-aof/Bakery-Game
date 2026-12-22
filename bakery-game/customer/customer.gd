extends Area2D

var goal

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var counters = get_tree().get_nodes_in_group("counter")
	for i in counters:
		if i.empty:
			counters.erase(i)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
