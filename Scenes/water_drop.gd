extends RigidBody2D
@onready var area_2d: Area2D = $Area2D
@onready var drop_sprite: Sprite2D = $DropSprite
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _ready() -> void:
	pass
	

func _on_area_2d_area_entered(_area: Area2D) -> void:
	await get_tree().create_timer(0.05).timeout #(randf_range(0.5,1)*0.1).timeout
	drop_sprite.visible = false
	gravity_scale = 0
	linear_velocity = Vector2(0,0)
	animation_player.play("ripple")

func _on_water_audio_2d_finished() -> void:
	queue_free()

#func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	#queue_free()
