extends Control


@onready var top_button: Control = $CanvasLayer/VBoxContainer/StartButton # 一番上のボタン
@onready var middle_button: Control = $CanvasLayer/VBoxContainer/HowToPlayButton # 真ん中のボタン
@onready var buttom_button: Control = $CanvasLayer/VBoxContainer/CreditButton # 一番下のボタン
@onready var correct_sound: AudioStreamPlayer = $CorrectSound # 決定ボタンのSE

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if (not Comon.choose):
		from_scene(Comon.now_choose)
	if (not TitleBgm.isPlaying()):
		TitleBgm.playBGM()
		

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


#他のシーンから遷移した場合に呼び出される処理
func from_scene(from: Scenes.SceneEnum) -> void:
	if (from == Scenes.SceneEnum.Main):
		top_button.grab_focus()
		Comon.choose = false
	elif (from == Scenes.SceneEnum.HowTo):
		middle_button.grab_focus()
		Comon.choose = false
	elif (from == Scenes.SceneEnum.Credit):
		buttom_button.grab_focus()
		Comon.choose = false


func _input(event: InputEvent) -> void:
	if (event.is_action_pressed("ui_up") and Comon.choose):
		top_button.grab_focus()
		Comon.choose = false
		return
	elif (event.is_action_pressed("ui_down") and Comon.choose):
		buttom_button.grab_focus()
		Comon.choose = false
		return


#スタートボタン
func _on_start_button_pressed() -> void:
	correct_sound.play(0)
	$FadeLayer/Fade.fade_out()
	TitleBgm.stopBGM()


#フェードアウトが終わったときの処理
func _on_fade_finish_fade_out() -> void:
	Scenes.change_to_main()
	Comon.now_choose = Scenes.SceneEnum.Main
	self.queue_free()

#遊び方ボタン
func _on_how_to_play_button_pressed() -> void:
	correct_sound.play(0)
	Scenes.change_to_how_to_play()
	Comon.now_choose = Scenes.SceneEnum.HowTo
	self.queue_free()


#クレジットボタン
func _on_credit_button_pressed() -> void:
	correct_sound.play(0)
	Scenes.change_to_credit()
	Comon.now_choose = Scenes.SceneEnum.Credit
	self.queue_free()
