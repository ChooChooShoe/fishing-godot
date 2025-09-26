extends BoxContainer

enum States {IDLE, CASTING, WAITING, HOOKING, CAUGHT, PULLBACK, FAILED, SHOWOFF }

var current_state = States.IDLE;

enum Buffs {PATIENCE, MOOCH};

var patience_active = false;
var mooch_active = null;

signal state_changed(new_state: States);

func set_state(new_state: States) -> void:

	if (current_state == new_state):
		return;

	match new_state:
		States.IDLE:
			print("Idle");
			$Cast.can_cast = true;
			$Hook.can_cast = true;
			$PowerHook.can_cast = true;
			$PrecisionHook.can_cast = true;
			$Mooch.can_cast = false;
		States.CASTING:
			print("Casting");
			$Cast.can_cast = false;
		States.WAITING:
			print("State: Waiting patience=%s" % [patience_active]);
			$Hook.can_cast = not patience_active;
			$PowerHook.can_cast = patience_active;
			$PrecisionHook.can_cast = patience_active;
		States.HOOKING:
			print("Reeling");
			$Cast.can_cast = true;
		States.CAUGHT:
			print("Caught");
		States.PULLBACK:
			print("Pullback");
		States.FAILED:
			print("Failed");
		States.SHOWOFF:
			print("Showoff");

	print("State change: %s -> %s" % [current_state, new_state]);
	state_changed.emit(new_state);
	get_tree().call_group("state_update", "_on_state_changed", new_state);
	current_state = new_state;


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("Action Manager ready");
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func _on_click_action_3_take_action(_toggled_on:bool) -> void:
	pass # Replace with function body.


func _on_mooch_take_action(_toggled_on:bool) -> void:
	pass # Replace with function body.


func _on_click_action_8_take_action(_toggled_on:bool) -> void:
	pass # Replace with function body.


func _on_toggle_patience_take_action(toggled_on:bool) -> void:
	print_debug("Toggle patience: %s" % toggled_on);
	patience_active = toggled_on;


func _on_precision_hook_take_action(_toggled_on:bool) -> void:
	print_debug("Precision hook");
	self.set_state(States.HOOKING);


func _on_power_hook_take_action(_toggled_on:bool) -> void:
	print_debug("Power hook");
	self.set_state(States.HOOKING);


func _on_hook_take_action(_toggled_on:bool) -> void:
	print_debug("Hook");
	self.set_state(States.HOOKING);

func _on_cast_take_action(_toggled_on:bool) -> void:
	print_debug("Casting");
	self.set_state(States.CASTING);
