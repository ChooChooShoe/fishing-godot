extends Node2D


@export var speed = 4000

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


var facing_right = true

func _physics_process(delta):
	var input_direction = Input.get_vector("left", "right", "up", "down")
	$CharacterBody2D.velocity = input_direction * speed * delta
	$CharacterBody2D.move_and_slide()

	if input_direction.x > 0 && facing_right == false:
		$CharacterBody2D.apply_scale(Vector2(-1, 1))
		facing_right = true
	if input_direction.x < 0 && facing_right == true:
		$CharacterBody2D.apply_scale(Vector2(-1, 1))
		facing_right = false

	


enum States {IDLE, CASTING, WAITING, HOOKING, CAUGHT, PULLBACK, FAILED, SHOWOFF }

func _on_action_state_changed(new_state:int) -> void:
	if new_state == States.CASTING:
		$CharacterBody2D/AnimationPlayer.play("casting_rod");
	if new_state == States.HOOKING:
		$CharacterBody2D/AnimationPlayer.play("hooking");


func _on_animation_finished(anim_name:StringName) -> void:
	if anim_name == "casting_rod":
		var pos = %Bobber.global_position;
		%Hook.global_position = pos;


func _on_area_2d_area_entered(area:Area2D) -> void:
	if area.name == "FishArea2D":
		print("Fish caught!")
		# $CharacterBody2D/AnimationPlayer.play("hooking");
		get_tree().call_group("action_manager", "set_state", States.HOOKING);
		area.get_parent().get_parent().queue_free();
	
