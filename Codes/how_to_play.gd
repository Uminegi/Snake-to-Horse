extends Control

@export var page: int = -1
@export var st: bool = false # 最初ならtrue
@export var en: bool = false # 最後ならtrue


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if (st): # 最初のシーンだったら
		pass
	elif (en): # 最後のシーンだったら
		pass
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.


func _input(event: InputEvent) -> void:
	if (event.is_action_pressed("ui_cancel")): # タイトルに戻る処理
		Scenes.change_to_title()
		queue_free()
