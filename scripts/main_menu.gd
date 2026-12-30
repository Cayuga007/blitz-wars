class_name MainMenu extends CanvasLayer


signal host_button_pressed
signal join_button_pressed

@export var login_fields: VBoxContainer
@export var play_options: VBoxContainer

@export var drop_in_button: Button
@export var host_button: Button
@export var join_button: Button

@export var back_button: Button


func _ready() -> void:
	login_fields.visible = false
	play_options.visible = true
	back_button.visible = false
	
	drop_in_button.pressed.connect(func(): pass)
	host_button.pressed.connect(func(): host_button_pressed.emit())
	join_button.pressed.connect(func(): join_button_pressed.emit())
