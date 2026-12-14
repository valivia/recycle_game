class_name Conveyor
extends Node3D


@onready var spawn_point: Marker3D = $SpawnPoint
@onready var inventory: Node3D = $Inventory
@onready var cover_light: AreaLight3D = %cover_light
@onready var display: MeshInstance3D = $display
@onready var display_timer: Timer = $display/display_timer


var color_default: Color;
@export var color_spawn: Color = Color.SEA_GREEN;
@export var items: Array[PackedScene] = [];

var current_text: String = "";
var current_text_index: int = 0;

func _ready() -> void:
	color_default = cover_light.light_color;
	_set_text("Waiting");
	
func _set_text(new: String):
	current_text = new;
	current_text_index = 0;
	_on_timer_timeout();

func spawn_item():
	_set_text("Processing");
	
	await get_tree().create_timer(0.8).timeout;
	var index = randi_range(0, items.size() - 1);
	var item: RigidBody3D = items[index].instantiate();
	item.rotation_degrees.y = randf_range(0.0, 360.0)
	spawn_point.add_child(item);
	
	cover_light.light_color = color_spawn;
	await get_tree().create_timer(3).timeout
	_set_text("Waiting");
	cover_light.light_color = color_default;
 	


func _on_timer_timeout() -> void:
	current_text_index += 1;
	
	var text_mesh: TextMesh = display.mesh;
	if current_text_index == current_text.length():
		text_mesh.text = current_text;
	else:
		text_mesh.text = current_text.substr(0, current_text_index);
		display_timer.start();
	
