extends ColorRect

"""
フェードイン  :だんだん明るく:1.0→0
フェードアウト:だんだん暗く  :0→1.0
"""

signal finish_fade_in
signal finish_fade_out

@export var fade_in_time: float = -1
@export var fade_out_time: float = -1

const DEFAULT_FADE_TIME: float = 3

var is_fade_in: bool = false
var is_fade_out: bool = false
var now_fade_time: float = 0
var fade_color: Color
var color_unit: float
var now_fade: float = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	is_fade_in = false
	is_fade_out = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#フェードイン処理
	if (is_fade_in):
		now_fade_time += delta # フェードイン中の時間を足す
		now_fade = 1 - (color_unit * now_fade_time)
		if (now_fade <= 0):
			now_fade = 0.0
		fade_color.a = now_fade
		color = fade_color
		#フェードインが終わった時の処理
		if (now_fade_time >= (fade_in_time if fade_in_time > 0 else DEFAULT_FADE_TIME)):
			is_fade_in = false
			Comon.is_fading = false
			finish_fade_in.emit()

	#フェードアウト処理
	elif (is_fade_out):
		now_fade_time += delta
		now_fade = color_unit * now_fade_time
		if (now_fade >= 1):
			now_fade = 1.0
		fade_color.a = now_fade
		color = fade_color
		#フェードアウトが終わった時の処理
		if (now_fade_time >= (fade_out_time if fade_out_time > 0 else DEFAULT_FADE_TIME)):
			is_fade_out = false
			Comon.is_fading = false
			finish_fade_out.emit()

#フェードインを始める
func fade_in() -> void:
	is_fade_in = true
	Comon.is_fading = true
	now_fade_time = 0
	fade_color = color
	color_unit = 1.0 / (fade_in_time if fade_in_time > 0 else DEFAULT_FADE_TIME)


#フェードアウトを始める
func fade_out() -> void:
	is_fade_out = true
	Comon.is_fading = true
	now_fade_time = 0
	fade_color = color
	color_unit = 1.0 / (fade_out_time if fade_out_time > 0 else DEFAULT_FADE_TIME)

#フェードインする時間を設定する
func set_fade_in_time(fade_time: float) -> void:
	fade_in_time = fade_time

#フェードアウトの時間を設定する
func set_fade_out_time(fade_time: float) -> void:
	fade_out_time = fade_time
