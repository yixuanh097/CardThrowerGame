extends ProjectileBuff
# doubles the damage of projectiles
@onready var timer:Timer = $Timer;
@export var effective_time = 3; # how long the buff lasts in seconds
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func process_projectile(proj: Projectile2D):
	proj.damage = proj.damage * 2;
	proj.modulate = "#FF0000";
	return proj;

func set_enable():
	timer = get_node("Timer");
	self.enable = true
	timer.start(effective_time);

func _on_timer_timeout() -> void:
	self.enable = false;
	print("timeout")
