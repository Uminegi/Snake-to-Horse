extends Node

enum SceneEnum {
	Main,
	HowTo,
	Credit

}

#パスのみを保存する
const SCENE_MAIN = "res://Scenes/main.tscn"
const SCENE_TITLE = "res://Scenes/UI/title.tscn"
const SCENE_END = "res://Scenes/UI/end.tscn"
const SCENE_HOWTOPLAY = "res://Scenes/UI/how_to_play01.tscn"
const SCENE_CREDIT = "res://Scenes/UI/credit.tscn"

var NODE_MAIN: Node
var NODE_TITLE: Node
var NODE_END: Node
var NODE_HOWTOPLAY: Node
var NODE_CREDIT: Node

#メインシーンの初期化
func init_main() -> void:
	NODE_MAIN = preload(SCENE_MAIN).instantiate()

#メインシーンへの遷移
func change_to_main() -> void:
	init_main()
	get_tree().root.add_child(NODE_MAIN)

#タイトルシーンの初期化
func init_title() -> void:
	NODE_TITLE = preload(SCENE_TITLE).instantiate()

#タイトルシーンへの遷移
func change_to_title() -> void:
	init_title()
	get_tree().root.add_child(NODE_TITLE)

#クレジットシーンの初期化
func init_credit() -> void:
	NODE_CREDIT = preload(SCENE_CREDIT).instantiate()

#クレジットシーンへの遷移
func change_to_credit() -> void:
	init_credit()
	get_tree().root.add_child(NODE_CREDIT)

#結果表示シーンの初期化
func init_end() -> void:
	NODE_END = preload(SCENE_END).instantiate()

#結果表示シーンの遷移
func change_to_end() -> void:
	init_end()
	get_tree().root.add_child(NODE_END)

#遊び方シーンの初期化
func init_how_to_play() -> void:
	NODE_HOWTOPLAY = preload(SCENE_HOWTOPLAY).instantiate()

#遊び方シーンへの遷移
func change_to_how_to_play() -> void:
	init_how_to_play()
	get_tree().root.add_child(NODE_HOWTOPLAY)
