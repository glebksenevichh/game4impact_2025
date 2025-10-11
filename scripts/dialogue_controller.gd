extends CanvasLayer
@onready var dialogue_label = $SpeechBubble/DialogueLabel
@onready var name_label = $SpeechBubble/NameLabel
@export var text_speed: float = 0.05
@export var line_pause: float = 2
var lines: Array = []
var current_index: int = 0
var char_index: int = 0
var timer: float = 0.0	
var is_typing: bool = false

func _ready():
	hide()

func _process(delta):
	if lines.is_empty():
		return
	
	var current_text = lines[current_index]["text"]
	name_label.text = lines[current_index]["name"] + ":"
	
	if char_index < current_text.length():
		is_typing = true
		timer += delta
		
		# Variable speed based on character
		var current_char = current_text[char_index - 1] if char_index > 0 else ""
		var char_speed = get_char_speed(current_char)
		
		if timer >= char_speed:
			timer = 0.0
			char_index += 1
			dialogue_label.text = current_text.substr(0, char_index)
	
	elif timer < line_pause:
		is_typing = false
		timer += delta
	else:
		current_index += 1
		if current_index >= lines.size():
			hide()
			lines.clear()
		else:
			char_index = 0
			timer = 0.0

func get_char_speed(character: String) -> float:
	match character:
		".", "!", "?":
			return text_speed * 8  # Long pause
		",", ";", ":":
			return text_speed * 3  # Medium pause
		"-":
			return text_speed * 2  # Short pause
		" ":
			return text_speed * 0.5  # Slightly faster
		_:
			return text_speed

func _input(event):
	if event.is_action_pressed("ui_accept") and not lines.is_empty():
		if is_typing:
			# Complete the current line instantly
			dialogue_label.text = lines[current_index]["text"]
			name_label.text = lines[current_index]["name"]
			char_index = lines[current_index]["text"].length()
			timer = 0.0
		else:
			# Move to next line
			current_index += 1
			if current_index >= lines.size():
				hide()
				lines.clear()
			else:
				char_index = 0
				timer = 0.0

func start(dialogue_lines: Array):
	lines = dialogue_lines
	current_index = 0
	char_index = 0
	timer = 0.0
	show()
