extends Node2D

@onready var customer_scene = preload("res://customer/customer.tscn")
@onready var entrance: Marker2D = $Entrance

@onready var furniture: TileMapLayer = $Furniture

var timer = 0


func _process(delta: float) -> void:
	timer += delta
	if timer >= 1:
		spawn_customer()
		timer = 0


func spawn_customer():
	var customer = customer_scene.instantiate()
	add_child(customer)
	customer.global_position = entrance.global_position
	customer.entrance = entrance.global_position


func _on_cancel_pressed() -> void:
	furniture.disable_placing()
