extends Item

@onready var projector: SpotLight3D = $projector
@onready var timer: Timer = $Timer

@export var frames:Array[NoiseTexture2D] = []
@export var material:ShaderMaterial

var idx:int = 0

func _ready():
	super._ready();
	if !self.is_defective:
		projector.show();
		timer.start();
		material.set_shader_parameter("intensity", 1.0)
	else:
		material.set_shader_parameter("intensity", 0.0)

func yurp():
	idx = (idx + 1) % frames.size()
	projector.light_projector = frames[idx];
	projector.rotation_degrees.z = randi_range(0, 360);
