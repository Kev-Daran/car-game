extends Control

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("something"):
		get_tree().change_scene_to_file("res://scenes/game.tscn")

func _ready() -> void:
	$Label2.text = "Best Time: " + str(Global.score)
