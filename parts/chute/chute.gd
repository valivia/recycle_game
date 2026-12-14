class_name Chute
extends Node3D


@export var flame_gradient: Gradient = Gradient.new();
@export var brightness: float = 10.0;
@export var duration: float = 1.0;

@export var is_trash: bool = false;

@onready var interior_lamp: AreaLight3D = $interior_lamp
@onready var text: MeshInstance3D = $text_mesh

signal item_deposited(is_correct: bool);

var tween:Tween

func _ready() -> void:
	var text_mesh: TextMesh = text.mesh;
	if is_trash:
		text_mesh.text = "✕"
	else:
		text_mesh.text = "✓"

func start_light_anim(): 
	if tween:
		tween.kill()

	tween = create_tween();
	tween.set_trans(Tween.TRANS_CUBIC);
	tween.set_ease(Tween.EASE_OUT);
	
	interior_lamp.light_energy = brightness;
	#interior_lamp.light_color = flame_gradient.get_color(0);
	interior_lamp.light_color = flame_gradient.get_color(0);

	interior_lamp.show();
	
	tween.set_parallel(true)
	tween.tween_property(
		interior_lamp,
		"light_energy",
		0.0,
		duration,
	);
	
	tween.set_trans(Tween.TRANS_LINEAR);
	tween.tween_method(
		func(x:float): interior_lamp.light_color = flame_gradient.sample(x),
		0.0, 1.0, duration
		)
	tween.set_parallel(false)

	tween.finished.connect(interior_lamp.hide);
	tween.play()

func _on_area_3d_body_entered(body: Node3D) -> void:
	if body is not Item:
		return;

	var item: Item = body;
	item_deposited.emit(item.is_defective == self.is_trash);
	item.queue_free();
	start_light_anim();
