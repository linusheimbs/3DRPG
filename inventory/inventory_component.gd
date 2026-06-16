class_name InventoryComponent extends Node

@export var inventory_size: int = 20

var slots: Array[InventorySlot]

signal item_added(index: int)

func _ready() -> void:
	for i in inventory_size:
		slots.append(InventorySlot.new())

func add_item(item_data: ItemData) -> bool:
	if not item_data:
		return false
	for slot in slots:
		if slot.item_data:
			if slot.item_data.id == item_data.id:
				slot.amount+=1
				return true
	for i in slots.size():
		var slot: InventorySlot = slots[i]
		if not slot.item_data:
			slot.item_data = item_data
			slot.amount += 1
			item_added.emit(i)
			return true
	return false

func remove_item(item_data: ItemData) -> bool:
	for slot in slots:
		if slot.item_data.id == item_data.id:
			slot.amount -= 1
			if slot.amount <= 0:
				slot.item_data = null
			return true
	return false

func has_item(item_data: ItemData) -> bool:
	if not item_data:
		return false
	for slot in slots:
		if slot.item_data.id == item_data.id:
			return true
	return false
