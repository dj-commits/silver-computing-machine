class_name PawnManager
extends Node2D

var selected: Array[CharacterBody2D]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	EventBus.character_clicked.connect(_on_character_clicked)
	EventBus.order_issued.connect(_on_order_issued)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _spawn_pawn(pawn: PackedScene, spawn_postion: Vector2):
	var spawned = pawn.instantiate()
	spawned.global_position = spawn_postion

func _on_character_clicked(clicked_body: CharacterBody2D):
	print("_on_character_clicked fired")
	clicked_body.selected = !clicked_body.selected
	selected.append(clicked_body)

func _on_order_issued(destination: Vector2, order: BLGUtils.Order ):
	for i in selected:
		i._add_to_orders(destination, order)
