class_name PlayerManager extends Node


@export var character_prefab: PackedScene
var players: Dictionary[int, Player] = {}


func add_player(id: int) -> void:
	var new_player: Player = Player.new()
	new_player.id = id
	new_player.character = add_character(id, new_player.username)
	players[id] = new_player


func add_character(player_id: int, username: String) -> Character:
	var new_character: Character = character_prefab.instantiate()
	new_character.name = str(player_id)
	get_parent().call_deferred("add_child", new_character)
	return new_character


func delete_player(id: int) -> void:
	rpc("rpc_delete_player", id)


@rpc("authority", "call_local")
func rpc_delete_player(id: int) -> void:
	_delete_player(id)


func _delete_player(id: int) -> void:
	delete_character(id)
	players.erase(id)


func delete_character(id: int) -> void:
	var character: Character = players[id].character
	if character:
		character.queue_free()
