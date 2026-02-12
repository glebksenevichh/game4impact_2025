extends Node3D
var entered: bool = false
var dialogue = [
		{
			"name": "Ship",
			"text": "LAST CALL FOR ANY PASSENGERS FOR THE ONE-WAY TRIP TO THE ISLAND UP NORTH!!!"
		},
		{
			"name": "Ship",
			"text": "YOU THERE. YES, YOU. THE PENGUIN. ARE YOU GOING UP NORTH?"
		},
		{
			"name": "Pen",
			"text": "yes!!!"
		},
		{
			"name": "Ship",
			"text": "GOOD. GET IN ME. NOW."
		},
	]

func _ready():
	process_mode = Node.PROCESS_MODE_ALWAYS

func _on_area_3d_body_entered(body: Node3D) -> void:
	if not entered:
		if body.name == "Penguin":
			print("entered")
			get_tree().paused = true
			entered = true
			$DialogueController.start(dialogue)




func _on_dialogue_finished() -> void:
	get_tree().paused = false
