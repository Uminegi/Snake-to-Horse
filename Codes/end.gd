extends Control

@onready var fade_node: Node = $CanvasLayer/Fade
@onready var result_sprite: Node = $CanvasLayer/ResultSprite
@onready var result_label: Node = $CanvasLayer/VBoxContainer/Result
@onready var point_label: Node = $CanvasLayer/VBoxContainer/Point

var points: Array[int] = [25, 40, 65, 72]
var names: Array[String] = ["巳年", "巳午巳年", "午巳年", "午午巳年", "午年"]
var files: Array[String] = ["result_snake.png", "result_snakehorse_0.png", "horse_snake.png", "horse_horse_snake.png", "result_horse.png"]
var result_num: int
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	result_num = 0
	Comon.now_choose = Scenes.SceneEnum.Main
	fade_node.fade_in()
	check_result()
	set_result()

#結果の文字を設定する
func set_result() -> void:
	point_label.text = "午ポイント : {0}".format([Comon.horse_score])
	result_label.text = "今年は{0}です".format([names[result_num]])
	result_sprite.texture = load("res://Images/{0}".format([files[result_num]]))

#結果の確認
func check_result() -> void:
	for i in points:
		if (Comon.horse_score < i):
			break
		result_num += 1


func _input(event: InputEvent) -> void:
	#フェード中じゃなければ
	if (not Comon.is_fading):
		if (event.is_action_pressed("ui_cancel")):
			Scenes.change_to_title()
			self.queue_free()
