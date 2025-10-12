extends Node3D
var entered: bool = false

var dialogue = [
	{
		"name": "Sally Skuas",
		"text": "oh hey, you're migrating too, right?"
	},
	{
		"name": "Sally Skuas",
		"text": "nice nice\nso like... you guys just... walk everywhere huh"
	},
	{
		"name": "Peng",
		"text": "we uhm.. waddle, actually\nnot much choice when you can't fly"
	},
	{
		"name": "Sally Skuas",
		"text": "right right, the whole flightless thing\nman that's gotta be rough for migration season\ni just kinda... whoosh\nand i'm there yknow?"
	},
	{
		"name": "Peng",
		"text": "must be nice...\nshow off"
	},
	{
		"name": "Sally Skuas",
		"text": "haha no offense!!\ni mean you guys are built different\nall that blubber, the swimming, very cool very cool\nbut like... overland?\nnuh uh nuh uh"
	},
	{
		"name": "Peng",
		"text": "tell me about it\nwe manage"
	},
	{
		"name": "Sally Skuas",
		"text": "respect tho\ni could never do that whole waddle-for-miles thing\nmy feet would be KILLING me\nanyway good luck out there\ntry not to get eaten or whatever"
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
		
func _on_dialogue_finished():
	get_tree().paused = false
	get_parent().get_node("Bird").leave()

func _on_entry_area_body_entered(body: Node3D) -> void:
	if not entered:
		get_parent().get_node("Bird").enter()
