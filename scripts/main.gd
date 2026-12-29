extends Node3D


const SERVER_PORT = 1027
const SERVER_IP = "127.0.0.1"


@export var main_menu: MainMenu
@export var arena_scene: PackedScene
@export var player_character_prefab: PackedScene


func _ready() -> void:
	if OS.has_feature("dedicated_server"):
		print("Starting dedicated server")
		become_host()
		spawn_arena()
	
	main_menu.host_button_pressed.connect(_on_host_button_pressed)
	main_menu.join_button_pressed.connect(_on_join_button_pressed)


func _on_host_button_pressed() -> void:
	become_host()
	spawn_arena()
	add_player()
	main_menu.hide()


func _on_join_button_pressed() -> void:
	var peer = ENetMultiplayerPeer.new()
	peer.create_client(SERVER_IP, SERVER_PORT)
	multiplayer.multiplayer_peer = peer
	main_menu.hide()


func become_host() -> void:
	var peer = ENetMultiplayerPeer.new()
	var error = peer.create_server(SERVER_PORT)
	if error != OK:
		print("Failed to start server: ", error)
		return
	
	multiplayer.multiplayer_peer = peer
	if not multiplayer.peer_connected.is_connected(add_player):
		multiplayer.peer_connected.connect(add_player)
	if not multiplayer.peer_disconnected.is_connected(delete_player):
		multiplayer.peer_disconnected.connect(delete_player)


func spawn_arena() -> void:
	var arena = arena_scene.instantiate()
	call_deferred("add_child", arena)


func add_player(id: int = 1) -> void:
	var player_character = player_character_prefab.instantiate()
	player_character.name = str(id)
	call_deferred("add_child", player_character)


func delete_player(id: int) -> void:
	rpc("rpc_delete_player", id)


@rpc("authority", "call_local")
func rpc_delete_player(id: int) -> void:
	_delete_player(id)


func _delete_player(id: int) -> void:
	var player_character = get_node_or_null(str(id))
	if player_character:
		player_character.queue_free()
