extends Node

@export var board_tile_library: Array[PackedScene]

var tile_size: Vector3 = Vector3(1.1, 0, 1.2) # Consistent with piece_constructor.gd

func lay_tiles(board_grid: Array[Vector3i]) -> void:
	for tile in board_grid:
		var random_tile_mesh: PackedScene = board_tile_library.pick_random()
		var tile_instance: Node = random_tile_mesh.instantiate()
		
		var tile_name_string = str(tile)
		tile_instance.name = tile_name_string
		
		var tile_position = Vector3(tile) * tile_size
		tile_instance.position = tile_position
		
		add_child(tile_instance)
		
	
