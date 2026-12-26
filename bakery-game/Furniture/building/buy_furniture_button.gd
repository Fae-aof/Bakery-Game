extends Button

@onready var image: TextureRect = $HBoxContainer/Image
@onready var title_label: Label = $"HBoxContainer/VBoxContainer/Title Label"
@onready var cost_label: Label = $"HBoxContainer/VBoxContainer/Cost Label"

@export var furniture : Furniture

@onready var click_fx: AudioStreamPlayer2D = $"Click FX"

func _ready() -> void:
	title_label.text = furniture.title
	cost_label.text = "Cost: " + str(furniture.cost)
	image.texture = furniture.sprite

func _on_pressed() -> void:
	if GameManager.money >= furniture.cost:
		
		click_fx.play()
		GameManager.building.emit(furniture)
