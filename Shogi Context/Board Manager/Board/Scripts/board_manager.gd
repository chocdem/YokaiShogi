extends Node

@onready var grid_constructor: Node = $GridConstructor
@onready var tile_manager: Node = $TileManager

func generate_board(file: int, rank: int) -> Array[Vector3i]:
	var board_grid: Array[Vector3i] = []
	board_grid = grid_constructor.create_grid(file, rank)
	tile_manager.lay_tiles(board_grid)
	return board_grid
