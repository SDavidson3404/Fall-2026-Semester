extends Node2D
class_name Gremlin

const SPEED: int = 70 # Speed Characteristic
var target # The target (player)
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $Grerrmlin/AudioStreamPlayer2D

# Runs on touching gremlin
func _on_body_entered(body: Node2D) -> void:
	# Checks if body is player
	if body.is_in_group("Player"):
		audio_stream_player_2d.play()
		# Runs die script
		body.die()

# Runs 60 times a second
func _physics_process(delta: float) -> void:
	# If there is not a target
	if not target:
		# Set target
		target = get_tree().get_first_node_in_group("Player")
	# Otherwise, if there is a target
	else:
		# Move towards Player
		global_position.x = move_toward(global_position.x, target.global_position.x, SPEED * delta)
		global_position.y = move_toward(global_position.y, target.global_position.y, SPEED * delta)
	
