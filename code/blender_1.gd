extends Node3D

func _ready():
	for mesh in find_children("*", "MeshInstance3D", true, false):
		if mesh.mesh:
			mesh.create_trimesh_collision()
