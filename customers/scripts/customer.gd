class_name Customer
extends Interactable

signal customer_served(approval: float)

var input_drink: Drink
var preferences: Array[CustomerPreference]


func _ready() -> void:
	var label_text: String = "I want a"
	for preference: CustomerPreference in preferences:
		label_text += " " + preference.name
	$Label.text = label_text + " drink"
	$Sprite2D.frame = randi_range(0, 1)

func start_interaction(player: Player) -> bool:
	var held_item: Item = player.inventory.held_item
	if held_item is not Drink:
		return false
	input_drink = held_item
	player.inventory.held_item = null
	var approval: float = check_drink_compatability(input_drink)
	emit_signal("customer_served", approval)
	return true


func check_drink_compatability(drink: Drink) -> float:
	var approval: float = 0
	
	for preference: CustomerPreference in preferences:
		approval += check_preference_compatability(drink, preference)
	
	return approval


func check_preference_compatability(drink: Drink, preference: CustomerPreference) -> float:
	var approval: float = 0
	
	for restriction in preference.restrictions:
		if drink.components.has(restriction):
			approval -= 1
	
	var init_requirement_size: int = preference.requirements.size()
	var new_requirements_list: Array[DrinkComponent] = preference.requirements.duplicate()
	for component: DrinkComponent in drink.components:
		new_requirements_list.erase(component)
	approval += 1 - (float(new_requirements_list.size()) / float(init_requirement_size))
	
	return approval
