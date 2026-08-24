extends Node

@export var piece_script: Script
@export var highlight_component: PackedScene
@export var highlight_component_material: Material
@export var default_king_model: PackedScene
@export var default_king_moves: Resource
@export var default_bishop_model: PackedScene
@export var default_bishop_moves: Resource
@export var default_rook_model: PackedScene
@export var default_rook_moves: Resource
@export var default_pawn_model: PackedScene
@export var default_pawn_moves: Resource

var tile_size: Vector3 = Vector3(1.1, 0, 1.2) # Consistent with tile_manager.gd

func generate_piece(uniquename: String, model: int, movement: int, pos: Vector3i, player: Node) -> Piece:
	var model_type: PackedScene
	var movement_type: Resource
	
	match model:
		0:
			model_type = default_king_model
		1:
			model_type = default_rook_model
		2:
			model_type = default_bishop_model
		7:
			model_type = default_pawn_model
		_:
			print("Unknown model!")
		
	match movement:
		0:
			movement_type = default_king_moves	
		1:
			movement_type = default_rook_moves	
		2:
			movement_type = default_bishop_moves	
		7:
			movement_type = default_pawn_moves
		_:
			print("Unknown movement!")
			
	
	var piece_instance: Node = model_type.instantiate()
	piece_instance.set_script(piece_script)

	piece_instance.name = uniquename
	piece_instance.default_movement = movement_type
	
	var piece_world_location: Vector3 = Vector3(pos) * tile_size
	piece_instance.piece_position = pos
	piece_instance.position = piece_world_location
	
	var piece_highlight_component: Node = add_highlight_compoenent(piece_instance)
	piece_instance.add_child(piece_highlight_component)
	
	piece_instance.connect("select_pressed", player._on_select_pressed)
	
	return piece_instance

func add_highlight_compoenent(scene: Node) -> Node:
	var instance_highlight_component: Node = highlight_component.instantiate()
	instance_highlight_component.collision_source = scene
	
	var mesh_node: MeshInstance3D = get_mesh_node(scene)
	instance_highlight_component.target_mesh = mesh_node
	
	instance_highlight_component.highlight_material = highlight_component_material
	
	return instance_highlight_component

func get_mesh_node(scene: Piece) -> MeshInstance3D:
	for child in scene.get_children():
		if child is MeshInstance3D:
			return child
	return
