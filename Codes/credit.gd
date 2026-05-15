extends Control


func _input(event: InputEvent) -> void:
	if (event.is_action_pressed("ui_cancel")): # タイトルに戻る処理
		Scenes.change_to_title()
		queue_free()
