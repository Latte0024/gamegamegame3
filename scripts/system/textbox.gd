extends Control


var dialogue : String 
@onready var textbox = $dialogue/HBoxContainer/HBoxContainer/text
@onready var picture = $dialogue/HBoxContainer/TextureRect


var textspeed = 0.0005
var alltextvisible : bool
var visible_characters : float

@onready var button1 = $choice/HBoxContainer/VBoxContainer2/HBoxContainer/Button1
@onready var button2 = $choice/HBoxContainer/HBoxContainer2/Button2
@onready var button3 = $choice/HBoxContainer/VBoxContainer/Button3
@onready var button4 = $choice/HBoxContainer/VBoxContainer/Button4


var a

var canend : bool
var alltext
var currenttext

func _process(delta: float) -> void:
	interact()



func _ready():
	alltextvisible = false
	currenttext = 0

	Dialogue.choice.connect(choose)
	Dialogue.talking.connect(talking)



func talking():

	if Dialogue.indialogue == true:
		textbox.visible_characters = 0


		dialogue = Dialogue.currenttext[currenttext]
		textbox.text = dialogue
		$".".visible = true
		typewriter()
		expression()

		if currenttext == Dialogue.currenttext.size() -1:
			currenttext = -1
			


func typewriter():
	
	while textbox.visible_characters != -1:
		textbox.visible_ratio += textspeed *1
		alltextvisible = false
		await get_tree().process_frame
		alltextvisible = true


func expression():
	picture = Dialogue.cexpression
	$dialogue/HBoxContainer/TextureRect.texture.region = Dialogue.cexpression


func interact():
	if Input.is_action_just_pressed("interact") and $".".visible == true :
		disappear()
		end()
		if alltextvisible == true and canend == false:
			currenttext = currenttext + 1
		print(currenttext)


		if alltextvisible == true and canend == false:
			talking()

func disappear():
	if textbox.visible_characters == -1 and currenttext == -1:
		canend = true



	elif textbox.visible_characters != -1 and alltextvisible == false:
		textbox.visible_characters = -1
		


func end():
	if Dialogue.haschoice == true and currenttext == -1 and alltextvisible == true:
		canend = false
		choose()
		$choice/HBoxContainer/VBoxContainer2/HBoxContainer/Button1.grab_focus()
	elif canend == true:
		Dialogue.indialogue = false
		$".".visible = false
		textbox.visible_characters = 0
		currenttext = -1
		canend = false
		get_tree().paused = false






func choose():
	choicechange()
	$dialogue.visible = false
	$choice.visible = true
	
	if Dialogue.choice4text == "":
		button4.visible = false
	else:
		button4.visible = true
	if Dialogue.choice3text == "":
		button3.visible = false
	else:
		button3.visible = true


func choicechange():
	button1.text = Dialogue.choice1text
	button2.text = Dialogue.choice2text
	button3.text = Dialogue.choice3text
	button4.text = Dialogue.choice4text



func _on_button_1_pressed() -> void:
	currenttext = 0
	Dialogue.choicevar = 1
	Dialogue.choice.emit()
	choiceend()
	talking()

func _on_button_2_pressed() -> void:
	currenttext = 0
	Dialogue.choicevar = 2
	Dialogue.choice.emit()
	choiceend()
	talking()

func _on_button_3_pressed() -> void:
	currenttext = 0
	Dialogue.choicevar = 3
	Dialogue.choice.emit()
	choiceend()
	talking()

func _on_button_4_pressed() -> void:
	currenttext = 0
	Dialogue.choicevar = 4
	Dialogue.choice.emit()
	choiceend()
	talking()


func choiceend():
	$dialogue.visible = true
	$choice.visible = false
