extends Node2D
class_name Card

@onready var ability_1: Label = $"Ability 1" # The first ability listed on the card
@onready var ability_2: Label = $"Ability 2" # The second ability listed on the card
@onready var ability_3: Label = $"Ability 3" # The third ability listed on the card
@onready var Name: Label = $Name # The name label
@onready var power: Label = $Power # The power label
@onready var toughness: Label = $Toughness # The toughness label
@onready var cost: Label = $Cost # The cost label
@onready var type: Label = $Type # The type label
var set_up: bool = false # A bool to check if it's set up
var Flying: bool = false # A bool to check if you can fly
var Heavy: bool = false # A bool to check if you have heavy
var Toxic: bool = false # A bool to check if you are toxic
var Power: int = 0 # The Power of the card
var Toughness: int = 0 # The toudhness of the card

# vvv Mana Cost 1 vvv
var Banshee: Array = ["Banshee", 1, "Spirit", true, false, false, 0, 1]
var Child: Array = ["Child", 1, "Human", false, false, false, 1, 1]
var Monkey: Array = ["Monkey", 1, "Monkey", false, true, false, 1, 1]
var Leech: Array = ["Leech", 1, "Leech", false, false, true, 0, 1]
var Baby_Hippo: Array = ["Baby Hippo", 1, "Hippo", false, true, false, 1, 1]
var Baby_Eagle: Array = ["Baby Eagle", 1, "Eagle", true, false, false, 1, 1]

# vvv Mana Cost 2 vvv
var Human: Array = ["Human", 2, "Human", false, false, false, 2, 2]
var Ape: Array = ["Ape", 2, "Ape", false, true, false, 2, 1]
var Eagle: Array = ["Eagle", 2, "Eagle", true, false, false, 2, 2]

# vvv Mana Cost 3 vvv
var Soldier: Array = ["Soldier", 3, "Human", false, true, false, 2, 2]
var Fallen_God: Array = ["Fallen God", 3, "Demi-God", true, true, true, 1, 1]

# vvv Mana Cost 4 vvv
var Captain: Array = ["Captain", 4, "Human", false, true, false, 3, 3]

# vvv Mana Cost 5 vvv
var Eagle_Solder: Array = ["Eagle Soldier", 5, "Eagle", true, false, false, 4, 4]

# vvv Mana Cost 6 vvv
var Emperor: Array = ["Emperor", 6, "Human", false, false, false, 6, 6]
var Prime_Eagle: Array = ["Prime Eagle", 6, "Eagle", true, false, false, 5, 5]

# vvv Mana Cost 7 vvv
var Sergeant: Array = ["Sergeant", 7, "Human", false, true, false, 7, 7]

# vvv Mana Cost 8 vvv
var Blorgal: Array = ["Blorgal", 8, "Demon", true, false, false, 7, 7]
var Leech_Queen: Array = ["Leech Queen", 8, "Leech", false, true, true, 6, 6]

# vvv Mana Cost 9 vvv
var Demon: Array = ["Demon", 9, "Demon", true, true, false, 6, 6]
var Eagle_God: Array = ["Eagle God", 9, "Eagle God", true, true, false, 7, 7]

# vvv Mana Cost 10 vvv
var Demon_Lord: Array = ["Demon Lord", 10, "Demon", true, true, false, 7, 7]

# vvv Mana Cost 11 vvv
var Greater_Demon: Array = ["Greater Demon", 11, "Demon", true, false, false, 10, 10]
var Bible_Angel: Array = ["Angel from the Bible", 11, "Angel", true, true, false, 9, 10]

# vvv Mana Cost 12 vvv
var Cthulu: Array = ["Cthulu", 12, "Horror", false, true, true, 12, 12]
var Ultima: Array = ["Ultima", 12, "God", true, true, true, 12, 12]

# vvv Cost Arrays vvv
var Mana_Cost1: Array = [Banshee, Child, Monkey, Leech, Baby_Hippo, Baby_Eagle]
var Mana_Cost2: Array = [Human, Ape, Eagle]
var Mana_Cost3: Array = [Soldier, Fallen_God]
var Mana_Cost4: Array = [Captain]
var Mana_Cost5: Array = [Eagle_Solder]
var Mana_Cost6: Array = [Emperor, Prime_Eagle]
var Mana_Cost7: Array = [Sergeant]
var Mana_Cost8: Array = [Blorgal, Leech_Queen]
var Mana_Cost9: Array = [Demon, Eagle_God]
var Mana_Cost10: Array = [Demon_Lord]
var Mana_Cost11: Array = [Greater_Demon, Bible_Angel]
var Mana_Cost12: Array = [Cthulu, Ultima]

# Update toughness text 60 times a second
func _physics_process(_delta: float) -> void: toughness.text = str(Toughness)

# Function to choose the cost
func Choose_Cost(Cost: int):
	# Create a card variable
	var card: Array
	# Match the argument and pick a random card of the correct value
	match Cost:
		1:
			card = Mana_Cost1.pick_random()
		2:
			card = Mana_Cost2.pick_random()
		3:
			card = Mana_Cost3.pick_random()
		4:
			card = Mana_Cost4.pick_random()
		5:
			card = Mana_Cost5.pick_random()
		6:
			card = Mana_Cost6.pick_random()
		7:
			card = Mana_Cost7.pick_random()
		8:
			card = Mana_Cost8.pick_random()
		9:
			card = Mana_Cost9.pick_random()
		10:
			card = Mana_Cost10.pick_random()
		11:
			card = Mana_Cost11.pick_random()
		12:
			card = Mana_Cost12.pick_random()
	# If the card exists
	if card:
		# Set up the card
		set_card(card[0], card[1], card[2], card[3], card[4], card[5], card[6], card[7])
	# Otherwise
	else:
		# Print the word ERROR
		print("ERROR")

# Function to set up the card
func set_card(CName: String, Cost: int, Type: String, CFlying: bool, CHeavy: bool, CToxic: bool, CPower: int, CToughness: int):
	# Set the stat texts
	Name.text = CName
	cost.text = str(Cost)
	type.text = Type
	power.text = str(CPower)
	toughness.text = str(CToughness)
	# Set the stats
	Power = CPower
	Toughness = CToughness
	# If you have flying
	if CFlying:
		# Put flying in ability 1 label and make it visible
		ability_1.text = "Flying"
		ability_1.visible = true
		Flying = true
	# If you have heavy
	if CHeavy:
		# Check if flying is there already and if so, put it on label 2, otherwise, put on label 1
		if CFlying:
			ability_2.text = "Heavy"
			ability_2.visible = true
		else:
			ability_1.text = "Heavy"
			ability_1.visible = true
		Heavy = true
	# Do the same for Toxic but checking both Flying and Heavy
	if CToxic:
		if CHeavy:
			if CFlying:
				ability_3.text = "Toxic"
				ability_3.visible = true
			else:
				ability_2.text = "Toxic"
				ability_2.visible = true
		else:
			if CHeavy:
				ability_2.text = "Toxic"
				ability_2.visible = true
			else:
				ability_1.text = "Toxic"
				ability_1.visible = true
		Toxic = true
	# Set set up to be true
	set_up = true

# Function to take damage
func take_damage(damage):
	# Lower toughness
	Toughness -= damage
	# If toughness is less than or zero
	if Toughness <= 0:
		# Reset the card
		reset()

# Function to reset the card
func reset():
	# set to invisible
	visible = false
	# An array of the stats to reset
	var stats_to_reset: Array = [power, toughness, cost, Name, type]
	# For loop for stats array
	for stat in stats_to_reset:
		# Reset stats
		stat.text = ""
	# Set set up to false
	set_up = false
	# Reset power and toughness
	Power = 0
	Toughness = 0
