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