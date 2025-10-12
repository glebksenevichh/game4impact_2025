extends Node3D

@export var scrumbulb_merdegor_bingmington = 1.0
@export var speed = 0.5
var y
var rand

func _ready():
	y = position.y
	rand = randf()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.y = y + sin(Time.get_ticks_msec() * speed / 1000.0 + rand * 10) * scrumbulb_merdegor_bingmington
