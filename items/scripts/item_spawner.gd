extends Node2D

@export var item: Item
@export var item_pickup_scene: PackedScene

@export var spawn_delay: float = 4.0

var current_spawned_item_pickup: ItemPickup

func _ready() -> void:
	spawn_item()

func spawn_item() -> void:
	var item_pickup: ItemPickup = item_pickup_scene.instantiate()
	item_pickup.item = item
	item_pickup.global_position = global_position
	current_spawned_item_pickup = item_pickup
	current_spawned_item_pickup.connect("picked_up", _item_picked_up)
	get_tree().get_first_node_in_group("ItemHolder").add_child(item_pickup)

func _item_picked_up() -> void:
	current_spawned_item_pickup = null
	await get_tree().create_timer(spawn_delay).timeout
	spawn_item()
