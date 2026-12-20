extends CharacterBody2D

var speed = 300
var sprint_multiplier = 2
var max_stamina = 100
var stamina = 100
var stamina_usage = 25 
var stamina_regen = 20
var slowed = false
var slowed_multiplier = 0.7

func _physics_process(delta: float) -> void:
	velocity.x = 0
	velocity.y = 0
	
	if Input.is_action_pressed("right"):
		velocity.x += 1
	if Input.is_action_pressed("left"):
		velocity.x += -1
	if Input.is_action_pressed("down"):
		velocity.y += 1
	if Input.is_action_pressed("up"):
		velocity.y += -1
	
	velocity.normalized()
	
	velocity *= speed
	
	if Input.is_action_pressed("sprint"):
		if stamina > 0:
			velocity *= sprint_multiplier
			stamina -= delta * stamina_usage
	else:
		if stamina < max_stamina:
			stamina += stamina_regen * delta
			
	if stamina == 0:
		slowed = true
	if stamina > 20:
		slowed = false
		
	if slowed == true:
		velocity *= slowed_multiplier
	
	move_and_slide()
