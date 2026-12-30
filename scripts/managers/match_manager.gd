class_name MatchManager extends Node


@export var arena_scene: PackedScene


func spawn_arena() -> void:
	var arena = arena_scene.instantiate()
	get_parent().call_deferred("add_child", arena)
