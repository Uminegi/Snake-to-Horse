extends Node

@onready var BGM_node: AudioStreamPlayer = $BMG_title
# Called when the node enters the scene tree for the first time.


func playBGM() -> void:
	BGM_node.play()

func stopBGM() -> void:
	BGM_node.stop()

func isPlaying() -> bool:
	return BGM_node.playing
