class_name DrinkComponentAdder
extends Interactable

@export var drink_component: DrinkComponent
@export var duration: float

var input_drink: Drink

@onready var timer: Timer = Timer.new()
@onready var item_pickup_scene:  PackedScene = preload("res://items/scenes/item_pickup.tscn")

func _ready() -> void:
	timer.wait_time = duration
	timer.autostart = false
	timer.one_shot = true
	timer.connect("timeout", _timer_timeout)
	add_child(timer)

func start_interaction(player: Player) -> bool:
	if timer.time_left > 0:
		return false
	var held_item: Item = player.inventory.held_item
	if held_item is not Drink:
		return false
	input_drink = held_item
	player.inventory.held_item = null
	timer.start()
	return true

func spawn_item(item: Item) -> void:
	var item_pickup: ItemPickup = item_pickup_scene.instantiate()
	item_pickup.item = item
	item_pickup.global_position = global_position
	get_tree().get_first_node_in_group("ItemHolder").add_child(item_pickup)

func _timer_timeout():
	var output_drink: Drink = Drink.new()
	output_drink.components = input_drink.components
	output_drink.components.append(drink_component)
	spawn_item(output_drink)
