extends Node

@onready var piece_constructor: Node = $PieceConstructor
@onready var player_one: Node = $PlayerOne
@onready var player_two: Node = $PlayerTwo

var board_grid: Array[Vector3i]
var piece_positions: Array[Vector3i]
var piece_number: int = 0

func init_players(grid: Array[Vector3i], one: Dictionary[int, Vector3i], two: Dictionary[int, Vector3i]) -> void:
	player_one.board_grid = board_grid
	player_two.board_grid = board_grid
	player_one.piece_positions = piece_positions
	player_two.piece_positions = piece_positions
	player_two.is_player_one = false
	place_pieces(grid, one, player_one)
	place_pieces(grid, two, player_two)

func place_pieces(grid: Array[Vector3i], placements: Dictionary[int, Vector3i], player: Node) -> void:
	for piece in placements.keys():
			piece_number += 1
			var string_piece_number: String = str(piece_number)
			var piece_instance = piece_constructor.generate_piece(string_piece_number + "A", piece, piece, placements[piece], player)
			player.add_child(piece_instance)
	player.init_pieces()
			
	
  
