extends Node2D

@onready var character: Character = $Character # The character
@onready var start: Button = $Start # The start button
@onready var score: Label = $Score # Score Label
@onready var enemies: Node2D = $Enemies # Enemy Parent Node
@onready var pickups: Node2D = $Pickups # Pickups Parent Node
@onready var restart: Node2D = $Restart # Loss Screen Parent Node
const GEM_SCENE = preload("res://Scenes/Gem.tscn") # Gem Scene Path
const GREMLIN_SCENE = preload("res://Scenes/grerrmlin.tscn") # Gremlin Scene Path

# Runs 60 times a second
func _physics_process(_delta: float) -> void:
	# Set score label text to reflect current score
	score.text = ("Score: " + str(character.Score))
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

# On Enemy Timer timeout
func _on_timer_timeout() -> void:
	# Create a gremlin
	var gremlin = GREMLIN_SCENE.instantiate()
	# Set global position
	gremlin.global_position = Vector2(-441.0, -181.0)
	# Add it to the scene
	enemies.add_child(gremlin)

# Runs on Gem timer timout
func _on_gem_timer_timeout() -> void:
	# Create a new gem
	var new_gem = GEM_SCENE.instantiate()
	# Set global Position
	new_gem.global_position = Vector2(randi_range(-500, 499), randi_range(-238, 271))
	# Add to tree
	pickups.add_child(new_gem)
	
