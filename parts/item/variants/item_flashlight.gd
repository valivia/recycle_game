extends Item

@onready var light: SpotLight3D = $light
@onready var flashlight: MeshInstance3D = $flashlight2/flashlight
const FlickerScript = preload("uid://d003q6so2ndwl")

func _ready() -> void:
	super._ready();
	if self.is_defective:
		light.set_script(FlickeringLight);
		light.emmisive_texture = flashlight.mesh.surface_get_material(2);
		light.min_time_on = 0.5;
		light.max_time_on = 1.5;
		light._ready();
