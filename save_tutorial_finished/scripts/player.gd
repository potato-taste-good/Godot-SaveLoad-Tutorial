extends Sprite2D
class_name Player

var move_speed: float = 300.0
var input_vector: Vector2

func _input(event: InputEvent) -> void:
	if event is InputEventKey:
		input_vector = Input.get_vector("move_left", "move_right", "move_up", "move_down")


func _process(delta: float) -> void:
	var velocity: Vector2 = input_vector * move_speed
	global_position += velocity * delta


func save_data() -> Dictionary:
	var data: Dictionary = {
		"position_x": global_position.x,
		"position_y": global_position.y,
		"coin_count": Game.coin_count
	}
	return data


func load_data(data: Dictionary) -> void:
	global_position.x = data.get("position_x", 0.0)
	global_position.y = data.get("position_y", 0.0)
	Game.coin_count = data.get("coin_count", 0)
