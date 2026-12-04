extends Node2D

var max_y_dist : int = 3
var max_x_dist : int = 8

@onready var eyeball: Sprite2D = $Eyeball
@onready var eye_sprite_2d: AnimatedSprite2D = $EyeSprite2D
@onready var anim_player: AnimationPlayer = $AnimationPlayer
@onready var boy : CharacterBody2D = GameManager.boy
@onready var detection_area_2d: Area2D = $detectionArea2D

func _process(_delta) -> void:
	var dir = global_position.direction_to(boy.global_position)
	eyeball.position = Vector2(dir.x * max_x_dist, dir.y * max_y_dist)

func _on_detection_area_2d_area_entered(_area: Area2D) -> void:
	detection_area_2d.set_deferred("monitoring", false)
	#detection_area_2d.call_deferred("queue_free")
	detection_area_2d.queue_free()
	anim_player.play("fade_in")
	
func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "fade_in":
		await get_tree().create_timer(3).timeout
		anim_player.play("blink")
	if anim_name == "blink":
		await get_tree().create_timer(randi_range(3,5)).timeout
		anim_player.play("blink")
		
