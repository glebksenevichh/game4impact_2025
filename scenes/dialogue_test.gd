extends Node3D

func _ready():
	var dialogue = 	[
		{
			"name": "Pietre Petrel",
			"text": "MEEELLLTINNNGGG MEEELLLTINNNGGG\nICE IS MEEELLLTINNNGGG"
		},
		{
			"name": "Pietre Petrel",
			"text": "oh oh oh hello penguin friend\nsorry sorry just\nTHE ICE... its breaking apart... crackkkk crackkkk"
		},
		{
			"name": "Pietre Petrel",
			"text": "i HATE the ice… breaking apart families breaking apart our home\nour home... going going GONE"
		},
		{
			"name": "Pietre Petrel",
			"text": "the iceberg... melting melting\ntoo warm too warm now\nwe gotta GOOO we gotta leave leave leave"
		},
		{
			"name": "Pietre Petrel",
			"text": "i heard... i heard theres an island\nup north up north\nstill cold there... i think... i hope"
		},
		{
			"name": "Pietre Petrel",
			"text": "seems warmer than here but but but\nnot like we got a CHOICE right? haha\ncant stay on melting ice... no no no"
		},
		{
			"name": "Pietre Petrel",
			"text": "im going NOW actually\ngonna fly up there\ncheck it out yknow?\nyou should come too little penguin"
		},
		{
			"name": "Pietre Petrel",
			"text": "oh... OH\nright right the flightless thing\nhmmmm yeah that IS tricky for you"
		},
		{
			"name": "Pietre Petrel",
			"text": "wellllll you'll figure it out!!\nim sure you will you will\ngotta go gotta GOOO\nlater pal"
		}
	]
	$DialogueController.start(dialogue)
