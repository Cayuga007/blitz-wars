extends Node3D


const SERVER_PORT = 1027
const SERVER_IP = "127.0.0.1"


func _ready() -> void:
	if OS.has_feature("dedicated_server"):
		print("Starting dedicated server")
		become_host()
	
	$Menu/HostButton.pressed.connect(_on_host_button_pressed)
	$Menu/JoinButton.pressed.connect(_on_join_button_pressed)


func _on_host_button_pressed() -> void:
	become_host()
	add_player()
	$Menu.hide()


func _on_join_button_pressed() -> void:
	pass


func become_host() -> void:
	pass


func add_player() -> void:
	pass


func delete_player() -> void:
	pass


func _delete_player() -> void:
	pass
