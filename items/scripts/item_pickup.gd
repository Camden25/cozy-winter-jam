class_name ItemPickup
extends Area2D

var item: Item

signal picked_up

func _ready() -> void:
	$Label.text = item.item_name
	$Sprite2D.texture = item.texture

func pick_up() -> void:
	emit_signal("picked_up")
	queue_free()
