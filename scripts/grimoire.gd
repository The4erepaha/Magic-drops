extends Control


var collection = []
var card = preload("res://scenes/spell_card.tscn")

func _ready() -> void:
	rebuild()



func has_spell(item):
	for spell in collection:
		if spell["name"] == item["name"]:
			return true
	return false

func show_item(item):
	if has_spell(item):
		return
	#print(item)
	collection.append(item)
	#print(collection)   # коллекция игрока с дропа сундука
	rebuild()
	

func rebuild():  # обновляет весь список что бы показать новый полный
	for child in $common/GridCommon.get_children():  # удаляет все старые карточки  что бы не было дубликатов
		child.queue_free()
	
	for item in collection: #проходим по всей коллекцией игрока и создаем Ui для каждого
		var new_card = card.instantiate()
		new_card.set_spell(item)
		$common/GridCommon.add_child(new_card)
