extends DamageBuff

@export var effective_time = 5;
var timer:Timer;
signal on_shield_activated(status:bool)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func set_enable():
	timer = get_child(0);
	timer.start(effective_time);
	self.enable = true;
	on_shield_activated.emit(true);


func _on_timer_timeout() -> void:
	self.enable = false;
	on_shield_activated.emit(false);
	print("timeout")

func process_damage(proj:Projectile2D) -> Projectile2D:
	proj.damage = 0;
	return proj;
