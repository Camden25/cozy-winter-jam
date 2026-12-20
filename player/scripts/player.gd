class_name Player
extends CharacterBody2D

var speed = 100
var sprint_multiplier = 2
var max_stamina = 100
var stamina = 100
var stamina_usage = 25 
var stamina_regen = 20
var slowed = false
var slowed_multiplier = 0.7

@onready var pickup_area: Area2D = $PickupArea
@onready var interaction_area: Area2D = $InteractionArea
@onready var inventory: Inventory = $Inventory
@onready var sprite: Sprite2D = $Sprite2D
@onready var held_item_sprite: Sprite2D = $HeldItemSprite

func _physics_process(delta: float) -> void:
	velocity.x = 0
	velocity.y = 0
	
	if Input.is_action_pressed("right"):
		velocity.x += 1
		sprite.frame = 0
		held_item_sprite.visible = true
	if Input.is_action_pressed("left"):
		velocity.x += -1
		sprite.frame = 0
		held_item_sprite.visible = true
	if Input.is_action_pressed("down"):
		velocity.y += 1
		sprite.frame = 0
		held_item_sprite.visible = true
	if Input.is_action_pressed("up"):
		velocity.y += -1
		sprite.frame = 1
		held_item_sprite.visible = false
	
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

func _process(_delta: float) -> void:
	set_held_item_texture()

func set_held_item_texture() -> void:
	if inventory.held_item == null:
		held_item_sprite.texture = null
		return
	if inventory.held_item.texture == null:
		held_item_sprite.texture = null
		return
	held_item_sprite.texture = inventory.held_item.texture

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pickup"):
		var valid_pickups = pickup_area.get_overlapping_areas()
		if valid_pickups.size() > 0:
			var pickup = valid_pickups[0]
			if pickup is ItemPickup:
				pickup.pick_up()
				inventory.pickup_item(pickup.item)
		else:
			if inventory.held_item != null:
				inventory.spawn_item(inventory.held_item)
				inventory.held_item = null
	
	if event.is_action_pressed("interact"):
		var valid_interactables = interaction_area.get_overlapping_areas()
		if valid_interactables.size() > 0:
			var interactable = valid_interactables[0]
			if interactable is Interactable:
				interactable.start_interaction(self)
