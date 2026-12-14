class_name ScoreScreen
extends Node3D

@onready var display: MeshInstance3D = $display

var tween:Tween;
var score:String = "00";

func _ready() -> void:
	update_score(0);

func show_incorrect():
	_update_mesh("x");
	blink();
	await get_tree().create_timer(2.0).timeout;
	_update_mesh(score);

func blink():
	if tween:
		tween.kill()
	
	tween = create_tween();
	
	for i in 2:
		tween.tween_property(display, "visible", false, 0.2);
		tween.tween_property(display, "visible", true, 0.2);
		
	tween.play();

func _update_mesh(value: String):
	var mesh: TextMesh = display.mesh;
	mesh.text = value

func update_score(new: int):
	score = str(new).pad_zeros(2);
	_update_mesh(score);
	if new != 0:
		self.blink();

	#for i in 2:
	#	display.hide()
	#	await get_tree().create_timer(0.2).timeout;
	#	display.show()
	#	await get_tree().create_timer(0.2).timeout;
