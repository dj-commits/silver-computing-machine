extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

func _unhandled_input(event: InputEvent) -> void:
	if(event.is_action_pressed("move_order")):
		print("game manager sees move_order")
		EventBus.order_issued.emit(get_global_mouse_position(), BLGUtils.Order.MOVE)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
	
