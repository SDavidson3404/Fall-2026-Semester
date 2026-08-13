extends Node2D

@onready var gpu_particles_2d: GPUParticles2D = $Node2D/GPUParticles2D

# Runs on touching Gem
func _on_body_entered(body: Node2D) -> void:
	# Checks if body is player
	if body.is_in_group("Player"):
		# Runs the function when you get a gem
		body.get_gem()
		# Deletes Gem
		queue_free()
