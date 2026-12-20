class_name TrashCan
extends Interactable

func start_interaction(player: Player) -> bool:
	var held_item: Item = player.inventory.held_item
	if held_item is not Item:
		return false
	player.inventory.held_item = null
	return true
