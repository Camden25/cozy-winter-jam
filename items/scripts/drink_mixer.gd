class_name DrinkMixer
extends Interactable

var input_drink_component: DrinkComponent
var input_drink: Drink

@export var duration: float

@onready var timer: Timer = Timer.new()
@onready var item_pickup_scene:  PackedScene = preload("res://items/scenes/drink_pickup.tscn")

func _ready() -> void:
	timer.wait_time = max(duration, 0.001)
	timer.autostart = false
	timer.one_shot = true
	timer.connect("timeout", _timer_timeout)
	add_child(timer)

func start_interaction(player: Player) -> bool:
	if timer.time_left > 0:
		return false
	
	var held_item: Item = player.inventory.held_item
	if held_item is not DrinkComponent and held_item is not Drink:
		return false
	
	if held_item is DrinkComponent:
		if input_drink_component != null:
			return false
		else:
			input_drink_component = held_item as DrinkComponent
	
	if held_item is Drink:
		if input_drink != null:
			return false
		else:
			input_drink = held_item as Drink
	
	player.inventory.held_item = null
	
	if input_drink != null and input_drink_component != null:
		timer.start()
	
	return true

func spawn_item(item: Item) -> void:
	var item_pickup: ItemPickup = item_pickup_scene.instantiate()
	item_pickup.item = item
	item_pickup.global_position = global_position
	get_tree().get_first_node_in_group("ItemHolder").add_child(item_pickup)

func _timer_timeout() -> void:
	var output_drink: Drink = Drink.new()
	output_drink.item_name = input_drink.item_name
	output_drink.texture = input_drink.texture
	output_drink.components = input_drink.components.duplicate()
	output_drink.components.append(input_drink_component)
	input_drink = null
	input_drink_component = null
	spawn_item(output_drink)
