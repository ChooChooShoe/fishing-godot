extends Node2D

@onready var fish: Sprite2D = $FishImage

var speed = 305;
var vspeed = 55;
var direction = 1;
var time = 0;

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	time = time + delta;
	fish.position.x = fish.position.x + delta * speed * direction;
	fish.position.y = fish.position.y + delta * vspeed  * sin(time);
	if fish.position.x > 1000:
		fish.flip_h =  true;
		direction = -1;
	elif fish.position.x < 10:
		direction = 1;
		fish.flip_h =  false;
