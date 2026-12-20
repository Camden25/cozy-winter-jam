extends ItemPickup

var drink: Drink

func _ready() -> void:
	drink = item as Drink
	$Label.text = drink.item_name
	$Sprite2D.texture = drink.texture
	for i in range(min(drink.max_size, drink.components.size())):
		$DrinkLayers.get_child(i).color = drink.components[i].color
