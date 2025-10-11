extends Control

func _ready():
	$DialogueController.start([
		"Hello! Im testing a longer dialogue option to see if the skipping works.",
		"Wahoo Wahoo Wahoo Wahoo Wahoo Wahoo Wahoo Wahoo Wahoo Wahoo Wahoo "
	])
