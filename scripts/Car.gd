# Car.gd (Финальная исправленная версия)
extends RigidBody2D

@export var engine_power = 800.0
@export var braking_power = 600.0
@export var steering_speed = 8.0
@export var max_steering_angle = 0.4 

# Ссылка на узел поворота
@onready var pivot_node = $Pivot

var steering_target = 0.0

func _integrate_forces(state):
    var input_vector = Vector2.ZERO
    input_vector.y = Input.get_action_strength("accelerate") - Input.get_action_strength("brake")
    input_vector.x = Input.get_action_strength("steer_right") - Input.get_action_strength("steer_left")

    # Движение
    if input_vector.y != 0:
        var force_dir = -global_transform.y * input_vector.y
        state.apply_central_force(force_dir * (engine_power if input_vector.y > 0 else braking_power))

    # Поворот (теперь обращаемся через сохраненную переменную)
    steering_target = input_vector.x * max_steering_angle
    var current_angle = pivot_node.rotation
    var diff = steering_target - current_angle
    
    if abs(diff) > 0.01:
        pivot_node.rotation = current_angle + diff * steering_speed * state.step