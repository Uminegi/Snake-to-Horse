extends Node2D

@onready var bar: Node = $CanvasLayer/GameUI/TopBar/Control/StaminaBar
@onready var Score_label: Node = $CanvasLayer/GameUI/TopBar/Control3/HorsePointLabel
@onready var Fade_rect: Node = $CanvasLayer/FadeRect
@onready var Time_label: Node = $CanvasLayer/GameUI/TopBar/Control2/TimeLeft

@export var normal_bar: Texture2D
@export var locked_bar: Texture2D
@export var max_time: int = 100

var left_time: int = 0 # 現在の残り時間
var pre_time: int = 0 # 時間を変えるか確認する用
var now_time: float = 0 # 現在の

var base_time_string: String = "年越しまであと\n{0}秒"
var color_time_string: String = "年越しまであと\n[color={1}]{0}[/color]秒"


func _ready() -> void:
	init_game()
	Fade_rect.fade_in()
	

#ゲームを始める際の初期化
func init_game() -> void:
	Comon.horse_score = 0
	Comon.sheep_score = 0
	change_score()
	bar.value = $Snake.get_stamina()
	left_time = max_time
	pre_time = -1
	now_time = 0
	set_time()
	Comon.is_finish = false

func _process(delta: float) -> void:
	if (Comon.is_fading or Comon.is_finish):
		return
	change_time(delta)
	var now_stamina: float = $Snake.get_stamina()
	bar.value = now_stamina
	if ($Snake.is_lock()):
		bar.texture_progress = locked_bar
	else:
		bar.texture_progress = normal_bar


#スコアが変わったときに呼び出される
func _on_snake_change_score() -> void:
	change_score()

func change_score() -> void:
	var label: String = "午ポイント : {0}".format([Comon.horse_score])
	Score_label.text = label

func change_time(delta: float) -> void:
	if (left_time == 0):
		Comon.is_fading = true
		Comon.is_finish = true
		$WaitTimer.start()
		$CanvasLayer/GameUI/FinishLabel.visible = true
		return
	now_time += delta
	left_time = int(ceil((float(max_time) - now_time)))
	if (pre_time != left_time):
		pre_time = left_time
		var time_string: String = ""
		if (left_time <= 3):
			time_string = color_time_string.format([left_time, "red"])
		else:
			time_string = base_time_string.format([left_time])
		Time_label.text = time_string


func set_time() -> void:
	var time_string: String = base_time_string.format([max_time])
	Time_label.text = time_string


#待ち時間が終わったときの処理
func _on_wait_timer_timeout() -> void:
	Fade_rect.fade_out()


#フェードアウトが終わったときの処理
func _on_fade_rect_finish_fade_out() -> void:
	Scenes.change_to_end()
	self.queue_free()


func _on_fade_rect_finish_fade_in() -> void:
	$BGM_play.play()
