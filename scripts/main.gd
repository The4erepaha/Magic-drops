extends Node2D

const save_path = "user://save.json"
var balance = 0    # баланс кликов в цифрах
var txtBalance = "Balance: " # просто вывод слова
var drops = [       # массив под предметы, preload - очень важная штука, грузить данные по ссылке
	{"name": "fireball", "rarity": "common", "icon": preload("res://sprites/fireball_icon.png")},
	{"name": "iceball", "rarity": "rare", "icon": preload("res://sprites/iceball_icon.png")},
	{"name": "stormshield", "rarity": "epic", "icon": preload("res://sprites/stormshield_icon.png")},
	{"name": "tornado", "rarity": "common", "icon": preload("res://sprites/tornado_icon.png")},
	{"name": "weater", "rarity": "epic", "icon": preload("res://sprites/weater_icon.png")},
	{"name": "fireball tier 2", "rarity": "legendary", "icon": preload("res://sprites/fireball_tier2_icon.png")},
	{"name": "forest", "rarity": "rare", "icon": preload("res://sprites/forest_icon.png")},
	{"name": "iceball tier 2", "rarity": "legendary", "icon": preload("res://sprites/iceball_tier2_icon.png")},
	{"name": "stormshield tier 2", "rarity": "legendary", "icon": preload("res://sprites/stormshield_tier2_icon.png")},
	{"name": "tornado tier 2", "rarity": "legendary", "icon": preload("res://sprites/tornado_tier2_icon.png")}
	]   

var inventory = []
var res
var inv2 = []
func _ready() -> void:    # функция ready - выполняет в начале прогпаммы 1 раз
	$Chest.visible = false
	$UI/SpellCard.visible = false
	$UI/claim.visible = false
	$UI/Grimoire.visible = false
	$UI/closeGri.visible = false
	load_game()
	restore_icons()
	$UI/Grimoire.collection = inventory
	$UI/Grimoire.rebuild()

func _physics_process(_delta: float) -> void: # выполняет каждую секунду
	$UI/click/Balance.text = txtBalance + str(balance)




func _on_click_pressed() -> void:
	balance += 1


func _on_buy_pressed() -> void:
	if balance >= 10:
		balance -= 10
		$Chest.visible = true
		$UI/buy.disabled = true     # делает кнопкой не кликабельной


func _on_open_pressed() -> void:
	_dropsSpell()
	$Chest.visible = false
	$UI/buy.disabled = false
	#$UI/drop.text = "Дроп:" + str(res)   # Вывод дропа в результате рандома
	$UI/SpellCard.visible = true
	$UI/claim.visible = true


func _on_claim_pressed() -> void:
	if not has_spell(res):
		inventory.append(res)
	$UI/Grimoire.collection = inventory
	$UI/Grimoire.rebuild()
	
	save_game()
	$UI/SpellCard.visible = false
	$UI/claim.visible = false
	


func _dropsSpell():
	var item = drops[randi() % drops.size()]   # рандом вещей из массива
	# print(drops[1]["rarity"])       #вывод определенного элемента (тут вывод будет = rare)
	#inventory.append(item)
	$UI/SpellCard.set_spell(item)   # передача данный из этой сцены в другую сцену в функцию
	res = item   
	#inventory.append(res)     # добавляем предмет в массив 
	#print(inventory)    # проверка работоспособности массива inventory
	inv2 = inventory
	$UI/Grimoire.show_item(res)  

# ниже две функции отвечающие за логику кнопки открытия и заркытия
func _on_open_grim_pressed() -> void: 
	if $UI/Grimoire.visible == false:
		$UI/openGrim.visible = true
	if $UI/openGrim.pressed:
		$UI/Grimoire.visible = true
		$UI/openGrim.visible = false
		$UI/closeGri.visible = true
func _on_close_gri_pressed() -> void:
	$UI/Grimoire.visible = false
	$UI/closeGri.visible = false
	$UI/openGrim.visible = true

func _on_exit_b_pressed() -> void:  #кнопка выхода
	get_tree().quit()

func save_game():   #функция для сохранения
	print("save stat")
	var file = FileAccess.open(save_path, FileAccess.WRITE) 
	var data = {
		"inventory": inventory
	}
	file.store_string(JSON.stringify(data))
	file.close()
	print("save work")

func load_game():
	if not FileAccess.file_exists(save_path):
		return
	
	var file = FileAccess.open(save_path, FileAccess.READ)
	
	var text = file.get_as_text()
	var data = JSON.parse_string(text)
	inventory = data["inventory"]
	file.close()

func restore_icons():
	for item in inventory:
		for spell in drops:
			if spell["name"] == item["name"]:
				item["icon"] = spell["icon"]

func has_spell(item):
	for spell in inventory:
		if spell["name"] == item["name"]:
			return true
	return false
