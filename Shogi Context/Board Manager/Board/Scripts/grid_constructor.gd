extends Node

func create_grid(file: int, rank: int) -> Array[Vector3i]:
	var board_grid: Array[Vector3i]
	var current_tile: Vector3i
	current_tile.z = 1
	for height in range(file):
		current_tile.x = 1
		for width in range(rank):
			board_grid.append(current_tile)
			current_tile.x += 1
		current_tile.z += 1
	return board_grid
	
