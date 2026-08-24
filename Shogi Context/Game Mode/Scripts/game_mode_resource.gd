extends Resource
class_name GameModeBase

@export var file: int
@export var rank: int
@export var player_one_piece_coordinates: Dictionary[Pieces, Vector3i]
@export var player_two_piece_coordinates: Dictionary[Pieces, Vector3i]

enum Pieces {King, Rook, Bishop, Gold, Silver, Knight, Lance, Pawn, Custom}
