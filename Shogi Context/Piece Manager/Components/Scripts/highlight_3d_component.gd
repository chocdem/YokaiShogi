extends Node
class_name Highlight3DComponent

signal mouse_detected

@export var collision_source: StaticBody3D
@export var target_mesh: MeshInstance3D
@export var highlight_material: Material

func _ready() -> void:
	if not collision_source or not target_mesh:
		push_warning("UnitSelectioncomponent missing required node assignments.")
		return
		
	collision_source.mouse_entered.connect(_on_mouse_entered)
	collision_source.mouse_exited.connect(_on_mouse_exited)

func _on_mouse_entered() -> void:
	if target_mesh and highlight_material:
		mouse_detected.emit()
		target_mesh.material_overlay = highlight_material

func _on_mouse_exited() -> void:
	if target_mesh:
		target_mesh.material_overlay = null
