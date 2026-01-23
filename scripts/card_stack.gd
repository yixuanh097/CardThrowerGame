extends Node2D
class_name CardStack

var card_stack:Array[Node2D] = [];
var shield_buff:PackedScene = load("res://scenes/shield_buff.tscn");
var proj_buff:PackedScene = load("res://scenes/red_projectile_buff.tscn");
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var shield = shield_buff.instantiate()
	card_stack.append(shield);
	self.add_child(shield);
	var proj = proj_buff.instantiate()
	card_stack.append(proj);
	self.add_child(proj);


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func flip() -> Node2D:
	var current = card_stack.get(0);  # pop the oldest card
	card_stack.remove_at(0);
	return current

func add(new_card) -> void:
	card_stack.append(new_card);

func is_empty() -> bool:
	return card_stack.is_empty();
