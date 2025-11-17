extends Node2D
var car_scene : PackedScene = preload("res://scenes/car.tscn")
var score: int = 0

func _on_area_2d_body_entered(_body: Node2D) -> void:
	call_deferred("change_scene")
	Global.score = min(score, Global.score)
	

func change_scene():
	get_tree().change_scene_to_file("res://scenes/title.tscn")

func _on_car_timer_timeout() -> void:
	var car : Area2D = car_scene.instantiate()
	var pos_marker : Marker2D = $CarStartPositions.get_children().pick_random()
	car.position = pos_marker.position
	$Objects.add_child(car)

	car.connect("body_entered", go_to_title)
	
func go_to_title(_body):
	call_deferred("change_scene")


func _on_game_timer_timeout() -> void:
	score += 1
	$CanvasLayer/ScoreLabel.text = 'Time Elapsed: ' + str(score)
