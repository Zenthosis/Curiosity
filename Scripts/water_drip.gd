extends Node2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var marker_2D: Marker2D = $Marker2D

var water_drop: Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_on_animation_player_animation_finished("")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func _on_animation_player_animation_finished(_anim_name: StringName) -> void:
	await get_tree().create_timer(randi_range(5,10)).timeout
	animation_player.play("water_dripping")
	#print("drip")

func _instantiate_drop() -> void:
	water_drop = Constants.water_drop_scene.instantiate()
	add_child(water_drop)
	water_drop.position = marker_2D.position
