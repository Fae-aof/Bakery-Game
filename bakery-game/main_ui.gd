extends CanvasLayer

@onready var money_label: Label = $"Money Label"
@onready var build_panel: Panel = $"Build Panel"
@onready var button_parent: HBoxContainer = $"Build Panel/MarginContainer/Button Parent"
@onready var cancel: Button = $Cancel
@onready var moving_label: Label = $"Build Panel/MarginContainer/Moving Label"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GameManager.connect("moving", activate_moving)
	GameManager.connect("placed", cancel.hide)
	GameManager.connect("placed", disable_moving)
	for i in button_parent.get_children():
		i.connect("pressed", activate_placing)

		
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	money_label.text = "Money: " + str(GameManager.money)

func _on_build_mode_pressed() -> void:
	if build_panel.visible:
		GameManager.build_mode_on = false
		build_panel.hide()
	else:
		GameManager.build_mode_on = true
		build_panel.show()

func activate_placing():
	cancel.show()

func _on_cancel_pressed() -> void:
	if GameManager.place_mode_on:
		GameManager.cancel_placing.emit()
	elif GameManager.move_mode_on:
		GameManager.return_furniture()
		GameManager.cancel_moving.emit()


func activate_moving(furniture : Furniture):
	cancel.show()
	moving_label.show()
	button_parent.hide()

func disable_moving():
	cancel.hide()
	moving_label.hide()
	button_parent.show()
