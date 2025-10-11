extends Node3D

func _ready():
	var dialogue = 	[
		{
			"name": "Pietre",
			"text": "MEEELLLTINNNGGG MEEELLLTINNNGGG\nICE IS MEEELLLTINNNGGG"
		},
		{
			"name": "Pietre",
			"text": "oh oh oh hello penguin friend\nsorry sorry just\nTHE ICE... its breaking apart... crackkkk crackkkk"
		},
		{
			"name": "Pietre",
			"text": "i HATE the ice… breaking apart families breaking apart our home\nour home... going going GONE"
		},
		{
			"name": "Me",
			"text": "wait, what's happening? I noticed things seemed different..."
		},
		{
			"name": "Pietre",
			"text": "the iceberg... melting melting\ntoo warm too warm now\nwe gotta GOOO we gotta leave leave leave"
		},
		{
			"name": "Pietre",
			"text": "i heard... i heard theres an island\nup north up north\nstill cold there... i think... i hope"
		},
		{
			"name": "Me",
			"text": " an island? > how far north?"
		},
		{
			"name": "Pietre",
			"text": "seems warmer than here but but but\nnot like we got a CHOICE right? haha\ncant stay on melting ice... no no no"
		},
		{
			"name": "Pietre",
			"text": "im going NOW actually\ngonna fly up there\ncheck it out yknow?\nyou should come too little penguin"
		},
		{
			"name": "Me",
			"text": "how am I supposed to get there? can't exactly fly..."
		},
		{
			"name": "Pietre",
			"text": "oh... OH\nright right the flightless thing\nhmmmm yeah that IS tricky for you"
		},
		{
			"name": "Pietre",
			"text": "wellllll you'll figure it out!!\nim sure you will you will\ngotta go gotta GOOO\nlater pal"
		}
	]
	$DialogueController.start(dialogue)
