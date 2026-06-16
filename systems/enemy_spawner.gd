class_name EnemySpawner extends Marker3D

func spawn_enemy(enemy: PackedScene, enemies_node: Node):
	var new_enemy: Enemy = enemy.instantiate()
	new_enemy.position = position
	enemies_node.add_child(new_enemy)
