class_name Item
extends RigidBody3D

@export var id: String;
@export var is_defective: bool = false;

func _ready():
	is_defective = randf() > 0.5;
	if is_defective:
		print("broken :(");
