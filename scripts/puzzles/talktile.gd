extends Area2D

@export var text = ""
@export var tilename : String = "placeholder"

@onready var currenttext = "TalktileDialogue" + str(tilename)

func _on_area_entered(area: Area2D) -> void:

	print(currenttext)

	get_tree().paused = true
	display()







func display():
	
	Dialogue.cexpression = Rect2(0,0,1,1)
	
	if tilename == "step":
		Dialogue.currenttext = TalktileDialogue.step
		
	
	
	
	
	queue_free()
	print(TalktileDialogue.step)
	Dialogue.indialogue = true
	Dialogue.talking.emit()
