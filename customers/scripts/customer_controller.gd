class_name CustomerController
extends Node2D

var approval: float = 0

var current_customer: Customer

@onready var cutomer_scene: PackedScene = preload("res://customers/scenes/customer.tscn")
@export var spawn_delay: float = 4.0

func _ready() -> void:
	spawn_customer()

func spawn_customer() -> void:
	var customer_instance: Customer = cutomer_scene.instantiate()
	customer_instance.global_position = global_position
	generate_preferences(customer_instance)

func generate_preferences(customer: Customer) -> void:
	for i in range(2):
		customer.preferences.append(load(customer_preference_resources.pick_random()))

var customer_preference_resources: Array[String] = [
	"res://customers/resources/chocolatey.tres",
	"res://customers/resources/coffee.tres",
	"res://customers/resources/festive.tres",
	"res://customers/resources/strong_coffee.tres",
	"res://customers/resources/super_chocolatey.tres",
]
