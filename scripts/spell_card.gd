extends Control




func set_spell(data):
	$NameSpell.text = data["name"]
	$Rarity.text = data["rarity"]
	$TextureRect.texture = data["icon"]
	print(data)
