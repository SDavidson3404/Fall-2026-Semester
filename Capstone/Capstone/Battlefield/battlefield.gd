extends Node2D

var turn: int = 0 # The variable for what turn it is
var mana_cooldown: int = 0 # The cooldown of increasing mana
var current_mana: int = 0 # The current mana given each turn
var setup: bool = false # Checks if game is set up
var attacking: bool = false # Checks if you are currently attacking
var attacker: Card # The card that is currently attacking
var active_player: Player # The active player
var inactive_player: Player # The other player
@onready var win_label: Label = $Win_Label # A label that says who wins
@onready var player: Player = $Player # Player 1
@onready var player_2: Player = $Player2 # Player 2
@onready var cost_stuff: Node2D = $"Cost Stuff" # The node of cost buttons for summons
@onready var label: Label = $"Turn Label" # The label that says the current turn
@onready var no_defense: Button = $"No Defence" # The button for claiming no defense
@onready var start: Button = $START # The start game button

# Function to start each turn
func start_turn():
	# If we are setup
	if setup:
		# Lower mana cooldown
		mana_cooldown -= 1
		# If mana cooldown is less than or equal to 0
		if mana_cooldown <= 0:
			# Add one to current mana
			current_mana += 1
			# Reset cooldown
			mana_cooldown = current_mana
		# Run add mana function
		add_mana()
		# Up the turn count by 1
		turn += 1
		# Update turn label
		label.text = ("TURN: " + str(turn))

# Function to add mana to player
func add_mana():
	# If player 1 is active
	if active_player == player:
		# Add mana to current mana of player 1
		player.Mana += current_mana
	# Otherwise
	else:
		# Add mana to current mana of player 2
		player_2.Mana += current_mana

# Runs 60 times a second
func win_check():
	# If player health is less than or equal to 0
	if player.Health <= 0:
		# Run win function with player 2 having won
		win_lose(2)
	# Otherwise, if Player 2 health is less than or equal to 0
	elif player_2.Health <= 0:
		# Run win function with player 1 having won
		win_lose(1)

# Function to end turn
func end_turn():
	# Reset if they attacked
	active_player.attacked = false
	inactive_player.attacked = false
	# If setup and you aren't attacking
	if setup and not attacking:
		# Set attacked to false
		# if player 1 is active
		if active_player == player:
			# Set player 2 to active
			active_player = player_2
			player_2.active = true
			# Set player 1 to inactive
			inactive_player = player
			player.active = false
			# Add mana function runs
			add_mana()
		# Otherwise
		else:
			# Set player 1 to active
			active_player = player
			player.active = true
			# Set player 2 to inactive
			inactive_player = player_2
			player_2.active = false
			# Update label for turn count
			label.text = ("Turn: " + str(turn))
			# Start turn function runs
			start_turn()

# runs on summon monster button pressed
func _on_button_pressed() -> void:
	# If it is setup
	if setup:
		# Get children of cost stuff node and save as variable
		var buttons: Array = cost_stuff.get_children()
		# For loop for button in this variable
		for button in buttons:
			# Split name into number and blank
			var namesplit1: PackedStringArray = button.name.split("Button")
			# Compare current mana to number of button
			if active_player.Mana >= int(namesplit1[1]):
				# Set button to visible
				button.visible = true

# Runs on a cost button being pressed
func _on_cost_pressed(cost: int) -> void:
	# If active player mana is higher than or equal to the cost
	if active_player.Mana >= cost and not attacking:
		# If player 1 is active
		active_player.set_up(cost)
		# For loop for buttons in the cost stuff
		for button in cost_stuff.get_children():
			# Set button to invisible and disabled
			button.visible = false

# Attack function
func attack(attacking_card_num: int):
	# If you havent attacked this turn
	if not active_player.attacked:
		# Set that you have attacked
		active_player.attacked = true
		# Set attacker to the card that is attacking
		attacker = active_player.get_attacking_card(attacking_card_num)
		# Make the no defense button visible
		no_defense.visible = true
		# Set that you are currently attacking
		attacking = true
		# get the buttons for inactive player
		var buttons: Array = inactive_player.get_buttons()
		# For loop for the buttons
		for button in buttons:
			# Make them visible and say "Defend"
			button.visible = true
			button.text = "Defend"

# Function to defend
func defend(defending_card_num: int):
	# Get the defending card
	var defending_card: Card = inactive_player.get_attacking_card(defending_card_num)
	# Variable to check if the card died
	var Adead: bool = false
	var Ddead: bool = false
	# Variable for if you can block
	var can_block: bool = false
	# Variable for Heavy overflow damage
	var over_dam: int = 0
	# If defending card has the method "take_damage"
	if defending_card.has_method("take_damage") and attacker.has_method("take_damage"):
		# If attacking card has flying
		if attacker.Flying:
			# If defending card has flying
			if defending_card.Flying:
				# Can block is true
				can_block = true
			# Otherwise
			else:
				# Can block is false
				can_block = false
		# Otherwise
		else:
			# Can block is true
			can_block = true
		# If attacker has heavy
		if attacker.Heavy:
			# Get over damage by doing power minus toughness and save as variable
			over_dam = attacker.Power - defending_card.Toughness
			# If over damage is less than or equal to 0
			if over_dam <= 0:
				# Over damage is 0
				over_dam = 0
		# If you can block
		if can_block:
			# If attacker has toxic
			if attacker.Toxic:
				Ddead = true
			if defending_card.Toxic:
				Adead = true
			# Run the method on defending card "take_damage" with damage being attacker's power
			defending_card.take_damage(attacker.Power)
			attacker.take_damage(defending_card.Power)
			# If over damage is over 0
			if over_dam > 0:
				# If player 1 is active
				if active_player == player:
					# Lower health by damage
					player_2.Health -= over_dam
				# Otherwise
				else:
					# Lower health by damage
					player.Health -= over_dam
			# If dead
			if Ddead:
				# Reset card
				defending_card.reset()
			# make defending card invisible
				defending_card.visible = false
			if Adead:
				attacker.reset()
				attacker.visible = false
			inactive_player.toggle_button_visibility(false)
			# Set no defense button to invisible
			no_defense.visible = false
			# Set attacking to flase
			attacking = false
	# Check if won
	win_check()

# Function to set the label who wins
func win_lose(Winning_Player: int):
	# Set the text of the label
	win_label.text = ("PLAYER " + str(Winning_Player) + " WINS!!!!")
	# Set win label to visible
	win_label.visible = true

# Function for when you have no defense
func no_defence():
	# Set no defense to invisible
	no_defense.visible = false
	# If there is an attacker
	if attacker:
		# If player 1 active
		inactive_player.Health -= attacker.Power
		inactive_player.toggle_button_visibility(false)
	# Attacking is set to false
	attacking = false
	# Set attacker to null
	attacker = null
	# Check if soemone won
	win_check()

# Runs on start game being pressed
func _on_start_pressed() -> void:
	# Set the active and inactive players
	active_player = player
	inactive_player = player_2
	# Start the turn
	start_turn()
	# Remove the start button
	start.queue_free()
	# Set up is true
	setup = true
	# End turn twice to fix a bug
	end_turn()
	end_turn()

# Runs on attack being pressed
func _on_attack_defend_pressed() -> void:
	# If a card is setup and player has not attacked
	if true in active_player.check_cards() and not active_player.attacked:
		# attacking is true
		attacking = true
		# Get buttons for active player
		for button in active_player.get_buttons():
			# Set it to visible and to say "Attack"
			button.text = "Attack"
			button.visible = true
