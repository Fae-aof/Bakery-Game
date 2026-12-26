extends Node2D

@onready var customer_scene = preload("res://customer/customer.tscn")
@onready var entrance: Marker2D = $Entrance

@onready var furniture: TileMapLayer = $Furniture

var timer = 0

func _process(delta: float) -> void:
	timer += delta
	var table_count = get_tree().get_nodes_in_group("table")
	var modifier = 0.15 * table_count.size()
	var cooldown = max(0.08, 1 - modifier)
	if timer >= cooldown:
		spawn_customer()
		timer = 0


func spawn_customer():
	var customer = customer_scene.instantiate()
	add_child(customer)
	customer.global_position = entrance.global_position
	customer.entrance = entrance.global_position
