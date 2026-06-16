class_name MoveableCharacter
extends CharacterBody3D

var current_speed: float = 0.0
var knockback_velocity: Vector3 = Vector3.ZERO

@export var speed: float = 5.0
@export var jump_velocity: float = 5.0
@export var movement_module: MovementModule
@export var jumping_module: JumpingModule
@export var health_component: HealthComponent
@export var hit_box: HitBoxComponent
@export var inventory: InventoryComponent

func _ready() -> void:
	if health_component:
		if not health_component.death.is_connected(on_death):
			health_component.death.connect(on_death)
	if hit_box:
		if not hit_box.got_hit.is_connected(on_getting_hit):
			hit_box.got_hit.connect(on_getting_hit)

func _process(_delta: float) -> void:
	pass

func get_move_vector() -> Vector2:
	if movement_module:
		return movement_module.get_move_vector()
	return Vector2.ZERO

func jump() -> bool:
	if jumping_module:
		return jumping_module.wants_to_jump()
	return false

func sprint() -> bool:
	return false

func on_getting_hit(damage_data: DamageData) -> void:
	if health_component:
		health_component.change_health(damage_data.amount)

func on_death() -> void:
	pass

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	elif jump():
		velocity.y = jump_velocity

	var movement_dir: Vector2 = get_move_vector()
	var direction: Vector3 = (transform.basis * Vector3(movement_dir.x, 0, movement_dir.y)).normalized()

	if sprint():
		current_speed = move_toward(current_speed, speed * 1.5, 0.5)
	else:
		current_speed = move_toward(current_speed, speed, 0.5)

	if direction != Vector3.ZERO:
		var base_velocity: Vector3 = direction * current_speed
		velocity.x = base_velocity.x
		velocity.z = base_velocity.z
		velocity += knockback_velocity
	else:
		velocity.x = move_toward(velocity.x, 0.0, 1.0)
		velocity.z = move_toward(velocity.z, 0.0, 1.0)

	knockback_velocity = knockback_velocity.move_toward(Vector3.ZERO, 20.0 * delta)

	move_and_slide()
