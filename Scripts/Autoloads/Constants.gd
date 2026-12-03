extends Node

const q_mark_scene = preload("res://Scenes/Commons/question_mark.tscn") 
const i_circle_scene = preload("res://Scenes/Commons/interact_circle.tscn")
const water_drop_scene = preload("res://Scenes/Environment/water_drop.tscn")
const dialog_dictionary: Resource = preload("res://Resources/dialogue_dict.tres")
const monster_main = preload ("res://Scenes/Monster/question_mark_monster.tscn")
const monster_repeat = preload ("res://Scenes/Monster/qmark_monster_repeat.tscn")

const opaque_res = preload("res://Resources/opaque_shader.tres")
enum LightTypes {NORMAL, HIDDEN, SECRET, SECRET_PHASE}
enum InteractTypes {DIALOGUE_ONLY, ITEM_PICKUP, ITEM_USE, REGION_TRIGGER, DIALOGUE_AND_CUTSCENE}
enum RepeatTypes {REPEAT, ONESHOT}
