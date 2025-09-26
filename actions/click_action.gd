@tool
extends Control

@export_range(0.0, 25, 0.01, "suffix:s", "or_greater")
var cooldown: float = 10.0;


@export var can_cast: bool = true:
	set(value):
		can_cast = value
		if not value:
			$Icon.modulate = Color(0.5, 0.5, 0.5, 1);
		else:
			$Icon.modulate = Color(1, 1, 1, 1);
	get:
		return can_cast

@export var icon_texture: Texture = preload("res://.godot/imported/Shark_Eye.png-f6e140c89c4c2e22d125ea4100319adc.ctex"):
	set(icon_texture):
		$Icon.texture = icon_texture;
		$Icon.queue_redraw();
	get:
		return $Icon.texture;

@export var toggle_mode: bool = false:
	set(x):
		$Button.toggle_mode = x;
		$CooldownNumber.text = "Off";
	get:
		return $Button.toggle_mode;


@export var shortcut_key: InputEvent:
	set(x):
		shortcut_key = x;
		var sc = Shortcut.new();
		if x != null:
			sc.events = [x];
		$Button.shortcut = sc
		$Hotkey.text = sc.get_as_text();
	get:	
		return shortcut_key;



signal take_action(toggled_on:bool);

signal cooldown_complete();

var current_cooldown = 0.0;

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Button.tooltip_text = name;
	self.set_process(false);


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if current_cooldown >= 0.01:
		current_cooldown = current_cooldown - delta;
		$CooldownNumber.text = "%.1f" % current_cooldown
		$Icon.modulate = Color(0.5, 0.5, 0.5, 1);
	else:
		$CooldownNumber.text = ""
		if can_cast == false:
			$Icon.modulate = Color(0.5, 0.5, 0.5, 1);
		else:
			$Icon.modulate = Color(1, 1, 1, 1);
		self.set_process(false);
		cooldown_complete.emit();
		print("Cooldown complete");


func _on_button_pressed() -> void:
	if self.toggle_mode == true:
		return;
	if can_cast == false:
		print("Can not use action '%s' yet, it is disabled" % self.name);
		return;
	if current_cooldown < 0.01:
		print("Action pressed '%s'" % self.name);
		self.set_process(true);
		current_cooldown = cooldown;
		take_action.emit(true);
	else:
		print("Can not use action '%s' yet, cooldown remaining: %.1f" % [self.name, current_cooldown]);


func _on_button_toggled(toggled_on: bool) -> void:
		print("Action toggled: %s" % toggled_on);
		# self.set_process(true);
		take_action.emit(toggled_on);
		if toggled_on:
			$CooldownNumber.text = "On";
		else:
			$CooldownNumber.text = "Off";
