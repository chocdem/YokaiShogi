class_name Piece extends AnimatableBody3D

signal select_pressed(node: Node)

var default_movement: Resource
var piece_position: Vector3i
var available_moves: Array[Vector3i] 

# Functions for piece selection
func _input_event(_camera: Node, event: InputEvent, _event_position: Vector3, _normal: Vector3, _shape_idx: int) -> void:
	if event.is_action_pressed("select"):
		select_pressed.emit(self)
