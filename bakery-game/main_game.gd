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

func _on_button_pressed() -> void:
	if GameManager.money >= 10:
		GameManager.money -= 10
		furniture.build_id = 401
		furniture.building = true

func spawn_customer():
	var customer = customer_scene.instantiate()
	add_child(customer)
	customer.global_position = entrance.global_position
	customer.entrance = entrance.global_position


func _on_buy_oven_pressed() -> void:
	if GameManager.money >= 25:
		GameManager.money -= 25
		furniture.build_id = 201
		furniture.building = true
