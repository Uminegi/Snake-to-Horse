extends Node
#共通して利用する変数

const GROUPE_HORSES = "horses" # グループ名
const GROUPE_SHEEP = "sheep" # 羊のグループ名

var horse_score: int
var sheep_score: int

var is_fading: bool = false
var is_finish: bool = false

var now_choose: Scenes.SceneEnum
var choose: bool = true