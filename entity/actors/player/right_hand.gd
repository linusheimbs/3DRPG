class_name RightHand extends Node3D

const WEAPON = preload("uid://cny4j5fy8wjbu")

@export var hitbox: HitBoxComponent
@export var user: MoveableCharacter

var equipped_slot: int = 0
var current_item: Item = null
var current_model: Node3D = null

func _ready() -> void:
	user.inventory.slot_changed.connect(equip_slot)

func _physics_process(_delta: float) -> void:
	if current_item == null:
		return

	var ctx: ItemUseContext = _make_context()

	if Input.is_action_just_pressed("primary_action"):
		current_item.primary_use(ctx)

	if Input.is_action_just_pressed("secondary_action"):
		current_item.secondary_use(ctx)

func equip_slot(index: int) -> void:
	equipped_slot = index
	var slot: InventorySlot = user.inventory.slots[index]

	# clear old model
	if current_model:
		current_model.queue_free()
		current_model = null

	if current_item:
		remove_child(current_item)
		current_item = null
	if slot.item_data == null:
		return

	# create item logic instance
	if slot.item_data.item_type == ItemData.WeaponType.WEAPON:
		current_item = WEAPON.instantiate()
		add_child(current_item)
		current_item.init(slot.item_data, user)
	else:
		return

func _make_context() -> ItemUseContext:
	var ctx: ItemUseContext = ItemUseContext.new()
	ctx.wielder = user
	ctx.hand = self
	ctx.hitbox = hitbox
	ctx.origin = current_model
	return ctx
