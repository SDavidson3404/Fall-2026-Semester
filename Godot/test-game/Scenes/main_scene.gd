extends Node2D

@onready var character: Character = $Character # The character
@onready var start: Button = $Start # The start button
@onready var score: Label = $Character/Score
@onready var enemies: Node2D = $Enemies # Enemy Parent Node
@onready var gems: Node2D = $Gems
@onready var restart: Node2D = $Character/Restart
@onready var label: Label = $Character/Restart/Label

# Runs 60 times a second
func _physics_process(_delta: float) -> void:
	# Set score label text to reflect current score
	score.text = ("Score: " + str(character.Score))
	if character.Score == 13:
		win()
	# If character is dead
	if character.dead:
		# Show the loss screen
		restart.visible = true

# Runs on button pressed
func _on_start_pressed() -> void:
	# Set character to be able to move
	character.can_move = true
	# Add character to player group
	character.add_to_group("Player")
	# Delete the button
	start.queue_free()

# Runs on Restart pressed
func _on_restart_pressed() -> void:
	# Reload scene
	get_tree().reload_current_scene()

func win():
	label.text = "YOU WIN"
	restart.visible = true
