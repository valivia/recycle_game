extends Control

var tween:Tween;

func _input(event: InputEvent) -> void:
	if !(event is InputEventKey or event is InputEventJoypadMotion or event is InputEventJoypadButton):
		return;
	
	if event is InputEventJoypadMotion and event.axis_value <= 0.1:
		return

	if tween != null:
		return;
	print(event.as_text())
	tween = create_tween();
	tween.tween_property(self, "modulate:a", 0.0, 2.0);
	tween.finished.connect(self.hide)
	tween.play();
