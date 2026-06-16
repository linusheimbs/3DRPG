class_name ItemData extends Resource

enum WeaponType {WEAPON}

@export var id: int
@export var display_name: String
@export var icon: Texture2D
@export var value: int
@export var item_model: PackedScene
@export var item_type: WeaponType = WeaponType.WEAPON
