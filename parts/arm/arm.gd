extends CharacterBody3D

@onready var grabber_light: SpotLight3D = %grabber_light
@onready var grabber_area: Area3D = %grabber_area
@onready var inventory_node: Node3D = %Inventory

var inventory: Node3D;

const SPEED:float = 2.0;

func _physics_process(delta: float) -> void:
	#velocity = velocity.move_toward(Vector3.ZERO, delta*velocity.length()/3)
	#velocity -= velocity * 1 * delta
	velocity *= 0.95
	
	var input = Vector3(
		Input.get_axis("move_left", "move_right"),
		Input.get_axis("move_down", "move_up"),
		Input.get_axis("move_forward", "move_backwards")
	).normalized();
	
	self.velocity += input * SPEED * delta
	
	
	move_and_slide()
	
	if hash(inventory) != hash(null) && !is_instance_valid(inventory):
		print("Inventory no longer valid")
		inventory = null;
		_re_enable();
	
	if Input.is_action_just_pressed("grab_release"):
		if inventory:
			_drop_item();
			grabber_light.light_color = Color.BLACK;
			get_tree().create_timer(0.5).timeout.connect(_re_enable)


func _drop_item():
	inventory.reparent(get_tree().current_scene);
	inventory.linear_velocity = Vector3.ZERO;
	inventory.angular_velocity = Vector3.ZERO;
	inventory.freeze = false;
	inventory = null;

func _re_enable():
	grabber_light.light_color = Color.RED;
	grabber_area.set_deferred("monitoring", true);

func _on_grabber_area_body_entered(body: Node3D) -> void:
	if inventory == null:
		inventory = body;
		inventory.freeze = true;
		inventory.global_position = inventory_node.global_position;
		inventory.reparent(inventory_node);
		
		grabber_area.set_deferred("monitoring", false);
		grabber_light.light_color = Color.GREEN;
