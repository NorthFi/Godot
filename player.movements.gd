extends CharacterBody2D

@export var move_speed = 100

# great turning for something like car or rocket
#if velocity.length() > 0:
		#rotation =atan2(velocity.y, velocity.x)

# Define the inputs in Project Settings
func _physics_process(delta):
	var input_direction = Input.get_vector("move_left", "move_right","move_up","move_down")
	velocity = input_direction * move_speed
	
	var sprite_player = $anim_player
	
	if input_direction.x <0: # Moving Left
		sprite_player.play("player.move.left")
	elif input_direction.x >0: # Moving Right
		sprite_player.play("player.move.right")
	elif input_direction.y <0: # Moving Left
		sprite_player.play("player.move.up")
	elif input_direction.y >0: # Moving Left
		sprite_player.play("player.move.down")
	else:
		sprite_player.play("player.idle")
		
	
	move_and_slide()
