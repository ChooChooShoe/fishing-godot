extends Node2D



var MAX_FISH: int = 100

var time: float = 0;

func _process(delta: float) -> void:
    time += delta;
    if time > 0.00001 && self.get_child_count() < MAX_FISH:
        var fish = preload("res://fish/basic_fish_ai.tscn").instantiate()
        add_child(fish)
        fish.position = Vector2(randf_range(0, 100), randf_range(0, 100))
        fish.scale = Vector2(randf_range(0.9, 1.5), randf_range(0.5, 1.5))
        fish.speed = randf_range(100, 500);
        fish.vspeed = randf_range(10, 50);
        fish.modulate = Color(randf_range(0.01, 1), randf_range(0.01, 1), randf_range(0.01, 1))
        time = 0