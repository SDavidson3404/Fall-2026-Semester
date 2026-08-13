extends CharacterBody2D
class_name Character

@onready var animation_player: AnimationPlayer = $AnimationPlayer
const SPEED: int = 6000 # Walking Speed
const RUN_SPEED: int = 12000 # Running Speed
var running: bool = false # Checks if you are running
var can_move: bool = false # Checks if you can move
var Score: int = 0 # Current Score
var dead: bool = false # Bool for if dead

# Function runs every input
func _input(event: InputEvent) -> void:
	# Checks if Shift is pressed
	if event.is_action_pressed("Run"):
		# Sets running to true
		running = true
	# Checks if run is released
	if event.is_action_released("Run"):
		# Sets running to false
		running = false

# Function runs 60 times a second
func _physics_process(delta: float) -> void:
	# Checks if you can move
	if can_move:
		# Finds the direction based on your inputs, creating a Vector 2, basically (X, Y)
		var dir: Vector2 = Input.get_vector("Move_Left", "Move_Right", "Move_Up", "Move_Down").normalized()
		# If you are running
		if running:
			# Sets velocity to direction times run speed, moving the character the amount in the earlier direction
			velocity = dir * RUN_SPEED * delta
		# If you are not running
		else:
			# Sets velocity to direction times regular speed, moving the character the amount in the direction
			velocity = dir * SPEED * delta
		if dir:
			animation_player.play("Walk")
		else:
			animation_player.stop()
		# Move the character
		move_and_slide()

# Runs on getting a gem
func get_gem():
	# Increase score by 1
	Score += 1

# Die Function
func die():
	# Set dead to true
	dead = true
	# Set self to invisible
	visible = false
	# Set can move to false
	can_move = false
