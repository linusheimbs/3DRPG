class_name InventoryComponent extends Node

@export var inventory_size: int = 20
@export var starting_items: Array[ItemData]

var slots: Array[InventorySlot]

signal slot_changed(index: int)

func _ready() -> void:
	for i in inventory_size:
		slots.append(InventorySlot.new())
	for item in starting_items:
		add_item(item)

func add_item(item_data: ItemData) -> bool:
	if not item_data:
		return false
	for i in slots.size():
		var slot: InventorySlot = slots[i]
		if slot.item_data:
			if slot.item_data.id == item_data.id:
				slot.amount+=1
				slot_changed.emit(i)
				return true
	for i in slots.size():
		var slot: InventorySlot = slots[i]
		if not slot.item_data:
			slot.item_data = item_data
			slot.amount += 1
			slot_changed.emit(i)
			return true
	return false

func remove_item(item_data: ItemData) -> bool:
	for i in slots.size():
		var slot: InventorySlot = slots[i]
		if slot.item_data.id == item_data.id:
			slot.amount -= 1
			if slot.amount <= 0:
				slot.item_data = null
			slot_changed.emit(i)
			return true
	return false

func has_item(item_data: ItemData) -> bool:
	if not item_data:
		return false
	for slot in slots:
		if slot.item_data.id == item_data.id:
			return true
	return false
