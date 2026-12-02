extends AnimationPlayer

signal sequence_finished ## For cutscenes that comprise of multiple dialogues

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GameManager.cutscene_player = self


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
	
func finish_sequence():
	sequence_finished.emit()
	print ("sequence_finished")
