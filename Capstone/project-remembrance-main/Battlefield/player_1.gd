extends Node
class_name Player

signal attack # Signal for when attacking
signal defend # Signal for when defending

var Health: int = 10 # Player health
var Mana: int = 0 # Player mana
var attacked: bool = false # Bool for if have attacked this turn
var active: bool = false # Bool for if currently active
@onready var health: Label = $Health # Label to show health
@onready var mana: Label = $Mana # Label to show the mana
@onready var cards: Node2D = $Cards # The node which all cards are under

# Function to set up a card
func set_up(cost: int):
	# For child in children of cards
	for child in cards.get_children():
		# If child is card and is set up
		if child is Card and child.set_up:
			# Continue the loop
			continue
		# Otherwise, if child is a card
		elif child is Card:
			# Set up the card
			child.Choose_Cost(cost)
			# Set the child to visible
			child.visible = true
			# End the loop
			return

# Update health and mana labels
func _physics_process(_delta: float) -> void:
	health.text = ("HP: " + str(Health))
	mana.text = ("MP: " + str(Mana))

# Function to get the buttons
func get_buttons():
	# Create an array for the buttons
	var buttons: Array
	# For child of cards
	for child in cards.get_children():
		# If child is a card
		if child is Card:
			# For child of child (grandchild)
			for grandchild in child.get_children():
				# If grandchild is a button
				if grandchild is Button:
					# Append the grandchild to the buttons array
					buttons.append(grandchild)
	# Return the array
	return buttons

# Function to get a card with a number 
func get_attacking_card(num: int):
	# Card name is "Card" plus the number given
	var card_name: String = ("Card" + str(num))
	# For child in cards node
	for child in cards.get_children():
		# If child's name is the same as the card name
		if child.name == card_name:
			# return the child
			return child

# Toggle button visibility
func toggle_button_visibility(visibility: bool):
	# get the buttons
	var buttons = get_buttons()
	# For button in array
	for button in buttons:
		# make it the visibility given
		button.visible = visibility

# On attack/defend pressed
func _on_button_pressed(card: int) -> void:
	# If you are active
	if active:
		# Emit the attack signal with the card number given as an argument
		attack.emit(card)
	# Otherwise
	else:
		# Emit the defend signal with the card number given as an argument
		defend.emit(card)
	# Set buttons to invisible
	toggle_button_visibility(false)

# Function to check if cards are set up
func check_cards():
	# Array for the four cards to say if they are set up
	var set_up_array: Array
	# For card in cards children
	for card in cards.get_children():
		# If child is a card
		if card is Card:
			# If the card is set up
			if card.set_up:
				# append true to the array
				set_up_array.append(true)
			# Otherwise
			else:
				# Append false to the array
				set_up_array.append(false)
	# Return the array
	return set_up_array
