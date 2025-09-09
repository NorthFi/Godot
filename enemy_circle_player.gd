extends CharacterBody2D
@onready var player:= $"../Player"

@export var speed = 150.0
@export var orbit_speed = 3.0
@export var orbit_radius = 50.0 # Distance in pixels
@export var chase_distance = 200.0


var is_orbiting = false
var current_angle = 0.0

func _physics_process(delta):
	if not player:
		# If the player is not found, stop processing
		return

	var distance_to_player = global_position.distance_to(player.global_position)

	if distance_to_player <= chase_distance:
		# Transition to orbiting state
		if not is_orbiting:
			is_orbiting = true
			# Set the starting angle based on the current position relative to the player
			var to_player = global_position - player.global_position
			current_angle = to_player.angle()
			
		orbit(delta)
	else:
		# Transition back to chasing state
		is_orbiting = false
		chase()
	
	move_and_slide()

func chase():
	# Move directly towards the player
	var direction = (player.global_position - global_position).normalized()
	velocity = direction * speed

func orbit(delta):
	# Increment the angle to rotate
	current_angle += orbit_speed * delta
	
	# Calculate the new position on the circle using trigonometry
	var orbit_vector = Vector2.from_angle(current_angle) * orbit_radius
	var target_position = player.global_position + orbit_vector
	
	# Move towards the calculated target position on the orbit path
	var direction = (target_position - global_position).normalized()
	velocity = direction * speed


#func _physics_process(delta):
	#var direction = ((player.global_position) - global_position).normalized()
	#velocity = direction * speed
	#move_and_slide()
