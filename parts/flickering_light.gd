class_name FlickeringLight
extends Light3D

@export var min_time_on:float = 1.0
@export var max_time_on:float = 10.0
@export var max_flickers:int = 4
@export var max_time_off:float = 0.3
@export var min_time_off:float = 0.01
@export var min_transition:float = 0.05
@export var max_transition:float = 0.1
@export var emmisive_texture: StandardMaterial3D;

var brightness = 1.0;

var tween:Tween
func _ready() -> void:
	brightness = self.light_energy
	reset()

func reset():
	if tween:
		tween.kill()

	tween = create_tween()
	tween.set_trans(Tween.TRANS_CIRC)
	
	var duration = randf_range(min_transition, max_transition);
	tween.tween_property(self, 'light_energy', brightness, duration);
	if emmisive_texture != null:
		tween.tween_property(emmisive_texture, "emission_enabled", true, duration)
	
	tween.tween_interval(randf_range(min_time_on, max_time_on))
	for i in randi_range(1, max_flickers):
		# Off
		duration = randf_range(min_transition, max_transition);
		tween.tween_property(self, 'light_energy', 0.0, duration)
		if emmisive_texture != null:
			tween.tween_property(emmisive_texture, "emission_enabled", false, duration)
		
		# On
		tween.tween_interval(randf_range(min_time_off, max_time_off))
		duration = randf_range(min_transition, max_transition);
		tween.tween_property(self, 'light_energy', brightness, duration)
		if emmisive_texture != null:
			tween.tween_property(emmisive_texture, "emission_enabled", true, duration)

	tween.finished.connect(reset)
	tween.play()
	
