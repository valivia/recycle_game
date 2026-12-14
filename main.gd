extends Node3D

@onready var conveyer_belt: Conveyor = $"Conveyer Belt"
@onready var chute_1: Chute = $chutes/chute1
@onready var chute_2: Chute = $chutes/chute2
@onready var score_screen: ScoreScreen = $ScoreScreen

var score = 0;

func _ready() -> void:
	conveyer_belt.spawn_item();
	
	chute_1.item_deposited.connect(on_item_deposited)
	chute_2.item_deposited.connect(on_item_deposited)
	
func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.keycode == Key.KEY_L and not event.pressed:
		conveyer_belt.spawn_item();

func increment_score(): 
	score += 1;
	score_screen.update_score(score);

func on_item_deposited(is_correct: bool):
	print("Correctly deposited: ", is_correct);
	if is_correct:
		increment_score();
	else:
		score_screen.show_incorrect();
	conveyer_belt.spawn_item();
