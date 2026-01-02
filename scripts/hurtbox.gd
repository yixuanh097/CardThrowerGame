extends Area2D

signal damage_detected(damage:Projectile2D);

func _on_body_entered(projectile: Node2D) -> void:
	if projectile.is_in_group("projectiles") and projectile is Projectile2D:
		projectile = projectile as Projectile2D
		if projectile.projectile_owner != get_parent():
			damage_detected.emit(projectile);
			projectile.queue_free()
