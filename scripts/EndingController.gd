extends Node3D
var entered: bool = false
signal dialoguefinished2
@export var ui: UIFade
var dialogue = [
		{
	"name": "Penguins",
	"text": "we've been standing here HOURS hours hours\nflippers numb... so numb\nwhere... where do we even GO if they say no?"
},
{
	"name": "Penguins",
	"text": "my chick is hungry... so hungry\nwalked SO FAR... swam SO FAR\nthe ice... our home... it just... GONE"
},
{
	"name": "Penguins",
	"text": "they want DOCUMENTS? PAPERS?\nwe got nothing! just... just ourselves\njust our families and... and hope"
},
{
	"name": "Penguins",
	"text": "heard they only let fifty through per day\nfifty! and theres HUNDREDS of us\nhundreds hundreds waiting waiting"
},
{
	"name": "Penguins",
	"text": "the guard keeps saying NO\nno no NO\nrules are rules they say\nbut... but we're DROWNING out there"
},
{
	"name": "Penguins",
	"text": "theres ICE here... theres ROOM here\nwhy... why won't they just... just LET US?"
},
{
	"name": "Penguins",
	"text": "my cousin made it through last season\nsaid theres fish... good fishing\nbut now... now they built a WALL"
},
{
	"name": "Penguins",
	"text": "we didnt CHOOSE this\nthe world got HOT... the ice MELTED\nand now... now they punish US for it?"
},
{
	"name": "Penguins",
	"text": "temporary status they said... six months\nsix months in a CAGE... a fence\nbut... but at least we're alive... for now"
},
{
	"name": "Penguins",
	"text": "what do we tell our chicks?\nwhat do we SAY when they ask\nwhy cant we go home... why why why"
},
{
	"name": "Penguins",
	"text": "we try again tomorrow\nand tomorrow and tomorrow\nuntil they let us... or until...\nuntil theres nothing LEFT to go back to"
}
	]

func _ready():
	process_mode = Node.PROCESS_MODE_ALWAYS

func _on_area_3d_body_entered(body: Node3D) -> void:
	if not entered:
		print("entered")
		get_tree().paused = true
		entered = true
		$DialogueController.start(dialogue)


func _on_dialogue_finished() -> void:
	get_tree().paused = false
	ui.fade_to_black()
	await get_tree().create_timer(1.5).timeout
	get_tree().change_scene_to_file("res://scenes/ending.tscn")
	
	
