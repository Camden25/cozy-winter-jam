class_name CustomerController
extends Node2D

var approval: float = 0

var current_customer: Customer

@onready var cutomer_scene: PackedScene = preload("res://customers/scenes/customer.tscn")
@export var spawn_delay: float = 4.0


func _ready() -> void:
	spawn_customer()


func spawn_customer() -> void:
	print("customer spawned")
	var customer_instance: Customer = cutomer_scene.instantiate()
	customer_instance.connect("customer_served", _customer_served)
	current_customer = customer_instance
	generate_preferences(customer_instance)
	add_child(customer_instance)


func generate_preferences(customer: Customer) -> void:
	for i in range(2):
		customer.preferences.append(load(customer_preference_resources.pick_random()))
	for preference: CustomerPreference in customer.preferences:
		print(preference.name)


func  _customer_served(new_approval: float) -> void:
	if current_customer:
		current_customer.queue_free()
	approval += new_approval
	$Label.text = "Approval: "  + str(approval)
	spawn_customer()


var customer_preference_resources: Array[String] = [
	"res://customers/resources/chocolatey.tres",
	"res://customers/resources/coffee.tres",
	"res://customers/resources/creamy.tres",
	"res://customers/resources/festive.tres",
	"res://customers/resources/strong_coffee.tres",
	"res://customers/resources/super_chocolatey.tres",
	"res://customers/resources/whipped_cream_topped.tres",
	"res://customers/resources/performative.tres",
	"res://customers/resources/sugar_rushy.tres",
	"res://customers/resources/caramel_topped.tres"
]
