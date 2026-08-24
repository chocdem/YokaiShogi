@tool
extends EditorScenePostImport

func _post_import(scene: Node) -> Object:
	# 1. Create the new AnimatableBody3D root node
	var new_root = AnimatableBody3D.new()
	new_root.name = scene.name
	
	if scene is Node3D:
		new_root.transform = scene.transform

	# 2. Arrays to hold the components we actually want to keep
	var meshes_to_keep: Array[Node] = []
	var collisions_to_keep: Array[Node] = []
	var static_bodies_to_delete: Array[Node] = []

	# 3. Scan the entire scene hierarchy to find and isolate the nodes
	_find_nodes_recursive(scene, meshes_to_keep, collisions_to_keep, static_bodies_to_delete)

	# 4. Strip the nodes from their old parents and move them to the AnimatableBody3D
	for mesh in meshes_to_keep:
		if mesh.get_parent():
			mesh.get_parent().remove_child(mesh)
		new_root.add_child(mesh)

	for collision in collisions_to_keep:
		if collision.get_parent():
			collision.get_parent().remove_child(collision)
		new_root.add_child(collision)

	# 5. Clean up and delete the old StaticBody3D nodes safely
	for static_body in static_bodies_to_delete:
		static_body.queue_free()

	# 6. Enforce valid Node Ownership so Godot can save the scene
	_set_owner_recursive(new_root, new_root)

	scene.queue_free() # Safely destroy the old root scene structure
	return new_root    # Return the new clean AnimatableBody3D root structure

# Helper function to recursively find meshes, shapes, and targets for deletion
func _find_nodes_recursive(node: Node, meshes: Array[Node], collisions: Array[Node], static_bodies: Array[Node]) -> void:
	if node is MeshInstance3D:
		meshes.append(node)
	elif node is CollisionShape3D:
		collisions.append(node)
	elif node is StaticBody3D:
		static_bodies.append(node)
		
	# Keep searching deeper down the branches
	for child in node.get_children():
		_find_nodes_recursive(child, meshes, collisions, static_bodies)

# Helper function to assign ownership so children save properly in Godot
func _set_owner_recursive(node: Node, root: Node) -> void:
	for child in node.get_children():
		child.owner = root
		_set_owner_recursive(child, root)
