extends CanvasLayer

signal dialogue_finished

@onready var dialogue_label = $Control/DialogueLabel
@onready var name_label = $Control/NameLabel
@onready var player_portrait = $Player
@onready var npc_portrait = $NPC
@onready var npc_audio_player = $NPCAudioPlayer
@onready var player_audio_player = $PlayerAudioPlayer

@export var text_speed: float = 0.05
@export var line_pause: float = 2
@export var player_talking: Texture2D
@export var player_idle: Texture2D
@export var npc_talking: Texture2D
@export var npc_idle: Texture2D
@export var player_name: String = "Me"

# Audio settings
@export var player_pitch_min: float = 1.0
@export var player_pitch_max: float = 1.2
@export var npc_pitch_min: float = 0.8
@export var npc_pitch_max: float = 1.0
@export var blip_interval: int = 2  # Play sound every N characters

var lines: Array = []
var current_index: int = 0
var char_index: int = 0
var timer: float = 0.0	
var is_typing: bool = false
var char_count: int = 0  # Track characters for audio timing

func _ready():
	hide()

func _process(delta):
	if lines.is_empty():
		return
	
	var current_text = lines[current_index]["text"]
	var current_name = lines[current_index]["name"]
	name_label.text = current_name + ":"
	
	# Determine if it's the player or NPC
	var is_player = (current_name == player_name)
	
	if char_index < current_text.length():
		is_typing = true
		timer += delta
		
		# Update textures - both always visible
		if is_player:
			player_portrait.texture = player_talking
			npc_portrait.texture = npc_idle
		else:
			npc_portrait.texture = npc_talking
			player_portrait.texture = player_idle
		
		var current_char = current_text[char_index - 1] if char_index > 0 else ""
		var char_speed = get_char_speed(current_char)
		
		if timer >= char_speed:
			timer = 0.0
			char_index += 1
			char_count += 1
			dialogue_label.text = current_text.substr(0, char_index)
			
			# Play blip sound every N characters (skip spaces and punctuation)
			var next_char = current_text[char_index - 1] if char_index > 0 else ""
			if char_count % blip_interval == 0 and not next_char in [" ", ".", ",", "!", "?", ";", ":", "-"]:
				play_blip(is_player)
	
	elif timer < line_pause:
		is_typing = false
		
		# Show idle texture when done typing
		if is_player:
			player_portrait.texture = player_idle
		else:
			npc_portrait.texture = npc_idle
		
		timer += delta
	else:
		current_index += 1
		if current_index >= lines.size():
			hide()
			lines.clear()
			dialogue_finished.emit() 
		else:
			char_index = 0
			char_count = 0
			timer = 0.0

func play_blip(is_player: bool):
	if is_player:
		player_audio_player.pitch_scale = randf_range(player_pitch_min, player_pitch_max)
		player_audio_player.play()
	else:
		npc_audio_player.pitch_scale = randf_range(npc_pitch_min, npc_pitch_max)
		npc_audio_player.play()

func get_char_speed(character: String) -> float:
	match character:
		".", "!", "?":
			return text_speed * 8
		",", ";", ":":
			return text_speed * 3
		"-":
			return text_speed * 2
		" ":
			return text_speed * 0.5
		_:
			return text_speed

func _input(event):
	if event.is_action_pressed("ui_accept") and not lines.is_empty():
		if is_typing:
			dialogue_label.text = lines[current_index]["text"]
			name_label.text = lines[current_index]["name"]
			char_index = lines[current_index]["text"].length()
			timer = 0.0
			
			# Stop audio when skipping
			player_audio_player.stop()
			npc_audio_player.stop()
			
			# Set to idle when skipping
			var is_player = (lines[current_index]["name"] == player_name)
			if is_player:
				player_portrait.texture = player_idle
			else:
				npc_portrait.texture = npc_idle
		else:
			current_index += 1
			if current_index >= lines.size():
				hide()
				lines.clear()
				dialogue_finished.emit()  
			else:
				char_index = 0
				char_count = 0
				timer = 0.0

func start(dialogue_lines: Array):
	lines = dialogue_lines
	current_index = 0
	char_index = 0
	char_count = 0
	timer = 0.0
	show()
