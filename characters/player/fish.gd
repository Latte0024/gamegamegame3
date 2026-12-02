extends CharacterBody2D

var inside : bool

func _process(delta: float) -> void:
	talking()

	
	


func talking():
	if inside == true and Input.is_action_just_pressed("interact"):
		get_tree().paused = true
		Dialogue.indialogue = true
		Dialogue.fish.emit()
		Dialogue.talking.emit()
		


func _on_area_2d_area_exited(area: Area2D):
	inside = false




func _on_area_2d_area_entered(area: Area2D):
	
	inside = true
	print(inside)
