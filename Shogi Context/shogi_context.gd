extends Node

@export var game_mode: Resource

@onready var board_manager: Node = $BoardManager
@onready var piece_manager: Node = $PieceManager

var board_grid: Array[Vector3i] = []

func _ready() -> void:
	if game_mode:
		board_grid = board_manager.generate_board(game_mode.file, game_mode.rank)
		piece_manager.board_grid = board_grid
		var piece_positions: Array[Vector3i] = game_mode.player_one_piece_coordinates.values()
		piece_positions.append_array(game_mode.player_two_piece_coordinates.values())
		piece_manager.piece_positions = piece_positions
		piece_manager.init_players(board_grid, game_mode.player_one_piece_coordinates, game_mode.player_two_piece_coordinates)
