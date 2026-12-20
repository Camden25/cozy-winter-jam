class_name SimpleMachine
extends Interactable

@export var input_item: Item
@export var output_item: Item
@export var duration: float

@onready var timer: Timer = Timer.new()
@onready var item_pickup_scene:  PackedScene = preload("res://items/scenes/item_pickup.tscn")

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
	if held_item != input_item:
		return false
	player.inventory.held_item = null
	timer.start()
	return true

func spawn_item(item: Item) -> void:
	var item_pickup: ItemPickup = item_pickup_scene.instantiate()
	item_pickup.item = item
	item_pickup.global_position = global_position
	get_tree().get_first_node_in_group("ItemHolder").add_child(item_pickup)

func _timer_timeout():
	if output_item != null:
		spawn_item(output_item)
