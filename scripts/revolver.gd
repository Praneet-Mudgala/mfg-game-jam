extends Node2D

enum Chamber {
	EMPTY,
	BULLET,
	CONFETTI
}

const TOTAL_CHAMBERS = 8

var current_dial: int = 1
var multiplier: int = 1

var chambers: Array[int] = []
var shots_remaining: int = 0

# dial: [bullets, confetti],
var dial_data = {
	1: [1, 0],
	2: [1, 1],
	3: [2, 1],
	4: [2, 2],
	5: [3, 2],
	6: [3, 3],
	7: [4, 3],
	8: [4, 4],
	9: [5, 3],
	10: [6, 2],
	11: [7, 1]
}

# dial: mult,
var dial_multipliers = {
	1: 1,
	2: 2,
	3: 2,
	4: 3,
	5: 4,
	6: 4,
	7: 5,
	8: 6,
	9: 7,
	10: 10,
	11: 20
}



func _ready():
	load_dial(1)



func load_dial(level: int):
	current_dial = clampi(level, 1, 11)
	
	multiplier = dial_multipliers[current_dial]
	
	chambers.clear()
	
	var bullets = dial_data[current_dial][0]
	var confetti = dial_data[current_dial][1]
	
	for i in range(bullets):
		chambers.append(Chamber.BULLET)
	
	for i in range(confetti):
		chambers.append(Chamber.CONFETTI)
	
	while chambers.size() < TOTAL_CHAMBERS:
		chambers.append(Chamber.EMPTY)
	
	chambers.shuffle()
	
	shots_remaining = TOTAL_CHAMBERS
	
	print("REVOLVER LOADED")
	print("Dial: ", current_dial)
	print("Bullets: ", bullets)
	print("Confetti: ", confetti)
	print("Empty: ", TOTAL_CHAMBERS - bullets - confetti)
	print("Money multiplier: ", multiplier)



func fire():
	if shots_remaining <= 0:
		print("Gun is empty!")
		load_dial(current_dial)
		return -1
	
	var result = chambers.pop_front()
	shots_remaining -= 1
	
	print("Shot fired!")
	print("Result: ", Chamber.keys()[result])
	
	load_dial(current_dial)
	
	return result



func crank_up():
	if current_dial < 11:
		load_dial(current_dial + 1)
	else:
		print("It's cranked to 11!")

func crank_down():
	if current_dial > 1:
		load_dial(current_dial - 1)
	else:
		print("You can't just remove all of the bullets, dude...")



func get_chamber_counts() -> Dictionary:
	var bullets = 0
	var confetti = 0
	var empty = 0
	
	for chamber in chambers:
		match chamber:
			Chamber.BULLET:
				bullets += 1
			Chamber.CONFETTI:
				confetti += 1
			Chamber.EMPTY:
				empty += 1
	
	return {
		"bullets": bullets,
		"confetti": confetti,
		"empty": empty
	}
