class_name Pawn
extends CharacterBody2D

@export var move_speed = 300.0
@export var jump_velocity = -400.0

var state: BLGUtils.PawnState
var move_destination: Vector2
var able: bool
var has_move_order: bool
var selected: bool
var order_dict: Dictionary[Vector2, BLGUtils.Order]

func _process_debug() -> void:
	print_debug(velocity)
func _ready() -> void:
	able = false
	state = BLGUtils.PawnState.IDLE
	

func _process(delta: float) -> void:
	_process_debug()
	_process_logic()
	
	move_and_slide()
	
func _process_logic():

	if(selected):
			$RingSprite.visible = true
	else:
		$RingSprite.visible = false
	
	if(!order_dict.is_empty()):
		state = BLGUtils.PawnState.MOVING
	
	match state:
		BLGUtils.PawnState.IDLE:
			if(able):
				_seek_order()
		BLGUtils.PawnState.MOVING:
			velocity = (move_destination - global_position).normalized()
				
func _state_transition(to: BLGUtils.PawnState):
	state = to

func _seek_order():
	pass
	
func _add_to_orders(dest: Vector2, order: BLGUtils.Order):
	print("_add_to_orders fired")
	print("dest: " + str(dest) + " // " + "order: " + str(order))
	if(!dest.distance_to(move_destination) < 5.0):
		print("not at dest yet")
		order_dict[dest] = order
		move_destination = dest

	
	


func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if(event.is_action_pressed("select")):
		EventBus.character_clicked.emit(self)
	
