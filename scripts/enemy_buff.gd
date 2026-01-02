extends DamageBuff
class_name EnemyBuff
# prevents enemy's damage on other enemies



func process_damage(proj:Projectile2D) -> Projectile2D:
	if proj.projectile_owner.get_groups().has("enemy"):
		proj.damage = 0;
	return proj;
		

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
