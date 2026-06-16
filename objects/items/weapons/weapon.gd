class_name Weapon extends Item

@export var attack_component: AttackComponent
@export var animation_player: AnimationPlayer

func init(data: ItemData, p_user: MoveableCharacter) -> void:
	super(data, p_user)
	if attack_component:
		attack_component.monitorable = false
		attack_component.monitoring = false
		attack_component.team_id = user.hit_box.team_id

func primary_use(_ctx: ItemUseContext) -> void:
	if animation_player:
		animation_player.play("primary_use")

func secondary_use(_ctx: ItemUseContext) -> void:
	pass
