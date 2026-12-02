extends Node


var happy = Rect2(144,0,144,144)
var sad = Rect2(288,0,144,144)

var choices : bool

func _ready() -> void:
	Dialogue.fish.connect(fish)
	Dialogue.choice.connect(choice)


#different functions for different versions of dialogue

func fish():
	text1()


func choice():
	options()


func text1():
	if choices == false:
		Dialogue.haschoice = true
		Dialogue.choice3text = "na idefigeyeljtj"
	
	
	Dialogue.cexpression = sad
	Dialogue.currenttext = [
	"aaaaaaaaaaaaa",
	"első szöveg aaaaaaaaaaaaaaaaaaaaaaaaaaaaaa",
	" MÁSODIK SZÖVEG",
	"lallalalallalaal",
	"oooooooooooooouuuuuuuuuuuuiuuuuuu"]


func options():
	Dialogue.haschoice = false
	choices = true
	Dialogue.currenttext = [
		 " "]





	if Dialogue.choicevar == 1:
		Dialogue.cexpression = happy
		Dialogue.currenttext = [
		"ihjajj öcsém geci"]
		Dialogue.haschoice = false

	elif Dialogue.choicevar == 2:
		Dialogue.cexpression = happy
		Dialogue.currenttext = [
		"ihjajj öcsém KURVAKURVA2"]
		Dialogue.haschoice = false

	elif Dialogue.choicevar == 3:
		Dialogue.cexpression = happy
		Dialogue.currenttext = [
		"ihjajj öcsém KURVAKURVA3"]
		Dialogue.haschoice = false

	elif Dialogue.choicevar == 4:
		Dialogue.cexpression = happy
		Dialogue.currenttext = [
		"ihjajj öcsém KURVAKURVA4",
		"asdasdasdasda",
		"asdasdasdasdasdasdasdas"]
		Dialogue.haschoice = false
