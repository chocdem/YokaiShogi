class_name PlayerBase extends Node

var is_player_one: bool = true
var piece_selected: bool = false
var selected_node: Node
var board_grid: Array[Vector3i] = []
var piece_positions: Array[Vector3i] = []
var tile_size: Vector3 = Vector3(1.1, 0, 1.2) # Consistent with tile_manager.gd

@export var tile_marker: PackedScene

func init_pieces():
	for child in get_children():
		if is_player_one:
			child.available_moves = calculate_moves(child.piece_position, child.default_movement)	
		else:
			var result: Array = child.default_movement.jump_locations.map(func(number): return number * -1)
			child.default_movement.jump_locations.assign(result)
			child.available_moves = calculate_moves(child.piece_position, child.default_movement)	

# Select pressed
func _on_select_pressed(node: Node):
	if not piece_selected:
		piece_selected = true
		selected_node = node
		for tile in node.available_moves:
			_generate_tile(node, tile)
	else:
		if node == selected_node:
			get_tree().call_group("select_marker", "queue_free")
			piece_selected = false
			selected_node = null
		else:
			get_tree().call_group("select_marker", "queue_free")
			piece_selected = true
			selected_node = node
			for tile in node.available_moves:
				_generate_tile(node, tile)

# Calculate moves
func _generate_tile(node: Node, tile: Vector3i):
		var instance_tile_marker: Node = tile_marker.instantiate()
		instance_tile_marker.add_to_group("select_marker")
		node.add_child(instance_tile_marker)
		instance_tile_marker.global_position = Vector3(tile) * tile_size

# Functions for calculating moves
func calculate_moves(start: Vector3i, default: Resource) -> Array[Vector3i]:
	var moves: Array[Vector3i]
	if default.sliding_directions:
		moves = calculate_sliding_moves(start, default.sliding_directions)
	if default.jump_locations:
			moves = calculate_jumping_moves(start, default.jump_locations)
	return moves

func calculate_sliding_moves(start: Vector3i, directions: Array[Vector3i]) -> Array[Vector3i]:
	var moves: Array[Vector3i]
	for dir in directions:
		var pos: Vector3i = start + dir
		while is_on_board(pos):
			if is_tile_occupied(pos):
				if is_enemy_piece(pos):
					moves.append(pos)
				break
			moves.append(pos)
			pos += dir
	return moves
	
func calculate_jumping_moves(start: Vector3i, locations: Array[Vector3i]) -> Array[Vector3i]:
	var moves: Array[Vector3i]
	for jump in locations:
		var pos: Vector3i = start + jump
		if is_on_board(pos):
			if is_tile_occupied(pos):
				if is_enemy_piece(pos):
					moves.append(pos)
				else:
					continue
			else:
				moves.append(pos)
	return moves
			
func is_on_board(pos: Vector3i):
	if pos in board_grid:
		return true
	return false
		
func is_tile_occupied(pos: Vector3i):
	if pos in piece_positions:
		return true
	return false
	
func is_enemy_piece(pos: Vector3i):
	pass
