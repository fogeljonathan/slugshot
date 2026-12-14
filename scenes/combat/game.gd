extends Node


func _ready() -> void:
	SIGNALS.game_over.connect(_on_game_over)
	SIGNALS.game_restart.connect(_on_game_restart)
	SIGNALS.pause.connect(_on_pause)
	SIGNALS.unpause.connect(_on_unpause)

func _on_pause():
	self.process_mode = Node.PROCESS_MODE_DISABLED

func _on_unpause():
	self.process_mode = Node.PROCESS_MODE_INHERIT

func _on_game_over():
	self.process_mode = Node.PROCESS_MODE_DISABLED
	
func _on_game_restart():
	self.process_mode = Node.PROCESS_MODE_INHERIT
