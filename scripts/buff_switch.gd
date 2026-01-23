extends Node2D
class_name BuffSwitch

@export var buffs: Array[Buff] = [];  # The buffs that the character obtained

signal take_damage(value:int);

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func add(new_buff: Buff):
	if buffs.has(new_buff):
		new_buff.set_enable();
	else:
		buffs.append(new_buff);
		new_buff.set_enable();

func get_damage_buffs() -> Array[Buff]:
	var damage_buffs: Array[Buff] = [];
	for buff in buffs:
		if buff is DamageBuff && buff.enable:
			damage_buffs.append(buff);
		else:
			pass
	return damage_buffs;

func get_projectile_buffs() -> Array[Buff]:
	var proj_buffs: Array[Buff] = [];
	for buff in buffs:
		if buff is ProjectileBuff && buff.enable:
			proj_buffs.append(buff);
	return proj_buffs;

func apply_damage_buffs(damage:Projectile2D) -> void:
	var damage_buffs = get_damage_buffs();
	var new_damage:Projectile2D = damage;
	if (damage_buffs.is_empty()):
		pass
	else:
		for buff in damage_buffs:
			buff = buff as DamageBuff
			new_damage = buff.process_damage(new_damage);
	take_damage.emit(-new_damage.damage);
					
func apply_proj_buffs(projectile:Projectile2D):
	var proj_buffs = get_projectile_buffs();
	var new_proj: Projectile2D = projectile;
	if (!proj_buffs.is_empty()):
		for buff in proj_buffs:
			buff = buff as ProjectileBuff
			new_proj = buff.process_projectile(projectile);
	return new_proj;
	
