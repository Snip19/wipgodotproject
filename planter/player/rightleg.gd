extends RigidBody2D

@export var max_extension_length = 50.0

@onready var leg = $CollisionShape2D

var cangrab = false


func _physics_process(_delta: float) -> void:
	var input_direction := Input.get_vector("right_left", "right_right", "right_up", "right_down")
	leg.position.y = max_extension_length * input_direction.length()


func _integrate_forces(_state: PhysicsDirectBodyState2D) -> void:
	var input_direction := Input.get_vector("right_left", "right_right", "right_up", "right_down")
	var leg_direction :Vector2 = leg.global_position - global_position
	var angle = leg_direction.angle_to(input_direction)
	angular_velocity = angle / get_physics_process_delta_time()
