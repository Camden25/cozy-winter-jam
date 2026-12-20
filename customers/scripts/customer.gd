class_name Customer
extends Interactable

var input_drink: Drink
var preferences: Array[CustomerPreference]

func start_interaction(player: Player) -> bool:
	var held_item: Item = player.inventory.held_item
	if held_item is not Drink:
		return false
	input_drink = held_item
	player.inventory.held_item = null
	check_drink_compatability(input_drink)
	return true

func check_drink_compatability(drink: Drink) -> float:
	return 0
