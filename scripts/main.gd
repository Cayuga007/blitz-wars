extends Node


const SERVER_PORT = 1027
const SERVER_IP = "127.0.0.1"

@export var player_manager: PlayerManager
@export var match_manager: MatchManager
@export var main_menu: MainMenu

var peer_username: String = "Guest"


func _ready() -> void:
	if OS.has_feature("dedicated_server"):
		print("Starting dedicated server")
		become_host()
	else:
		main_menu.host_button_pressed.connect(_on_host_button_pressed)
		main_menu.join_button_pressed.connect(_on_join_button_pressed)


func become_host() -> void:
	var peer = ENetMultiplayerPeer.new()
	var error = peer.create_server(SERVER_PORT)
	if error != OK:
		print("Failed to start server: ", error)
		return
	
	multiplayer.multiplayer_peer = peer
	if not multiplayer.peer_connected.is_connected(_on_peer_connected):
		multiplayer.peer_connected.connect(_on_peer_connected)
	if not multiplayer.peer_disconnected.is_connected(_on_peer_disconnected):
		multiplayer.peer_disconnected.connect(_on_peer_disconnected)
	match_manager.spawn_arena()


func _on_host_button_pressed() -> void:
	become_host()
	player_manager.add_player(1)
	main_menu.hide()


func _on_join_button_pressed() -> void:
	var peer = ENetMultiplayerPeer.new()
	var error = peer.create_client(SERVER_IP, SERVER_PORT)
	if error != OK:
		print("Failed to connect client: ", error)
		return
	
	multiplayer.multiplayer_peer = peer
	main_menu.hide()


func _on_peer_connected(id: int) -> void:
	player_manager.add_player(id)


func _on_peer_disconnected(id: int) -> void:
	player_manager.delete_player(id)
