class_name Inventory
extends Node2D

var held_item: Item

@onready var item_pickup_scene:  PackedScene = preload("res://items/scenes/item_pickup.tscn")
@onready var drink_pickup_scene:  PackedScene = preload("res://items/scenes/drink_pickup.tscn")

func pickup_item(item: Item) -> void:
	if held_item != null:
		spawn_item(held_item)
	held_item = item

func spawn_item(item: Item) -> void:
	var item_pickup: ItemPickup = item_pickup_scene.instantiate()
	if item is Drink:
		item_pickup = drink_pickup_scene.instantiate()
	item_pickup.item = item
	item_pickup.global_position = global_position
	get_tree().get_first_node_in_group("ItemHolder").add_child(item_pickup)
