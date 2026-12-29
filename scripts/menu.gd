class_name MainMenu extends CanvasLayer


signal host_button_pressed
signal join_button_pressed

@export var username_line_edit: LineEdit
@export var password_line_edit: LineEdit
@export var host_button: Button
@export var join_button: Button


func _ready() -> void:
	host_button.pressed.connect(func(): host_button_pressed.emit())
	join_button.pressed.connect(func(): join_button_pressed.emit())
