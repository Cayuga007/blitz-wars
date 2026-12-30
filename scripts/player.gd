class_name Player extends Node


var id: int = 0

var username: String = "Guest"
var frags: int = 0
var points_captured: int = 0
var victories: int = 0

var job: String
var money: int
var character: Character


func get_user_data() -> void:
	pass # Http request get player data
