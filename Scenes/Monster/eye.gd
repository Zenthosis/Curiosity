extends Node2D

var max_y_dist : int = 3
var max_x_dist : int = 8
var stop_idle: bool = false

@onready var eyeball: Sprite2D = $Eyeball
@onready var starting_eye_sprite_2d: AnimatedSprite2D = $StartingEyeSprite2D
@onready var eye_sprite_2d: AnimatedSprite2D = $EyeSprite2D
@onready var anim_player: AnimationPlayer = $AnimationPlayer
@onready var boy : CharacterBody2D = GameManager.boy

func _process(_delta) -> void:
	var dir = global_position.direction_to(boy.global_position)
	eyeball.position = Vector2(dir.x * max_x_dist, dir.y * max_y_dist)


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "q_mark_facade_in":
		anim_player.play("q_mark_facade_idle")
	if anim_name == "q_mark_facade_idle":
		if stop_idle == true:
			anim_player.play("q_mark_monster_formation")
		else:
			anim_player.play("q_mark_facade_idle")
	if anim_name == "q_mark_monster_formation":
		#starting_eye_sprite_2d.visible = false
		#eye_sprite_2d.visible = true
		#eyeball.process_mode = Node.PROCESS_MODE_INHERIT
		#eyeball.visible = true
		await get_tree().create_timer(5).timeout
		anim_player.play("blink")
	if anim_name == "blink":
		await get_tree().create_timer(randi_range(10,15)).timeout
		anim_player.play("blink")
		
#called through CutscenePlayer
func _stop_idle():
	stop_idle = true
	
