extends CharacterBody2D

@export var min_run_speed: float = 250.0 # 最低速度
@export var max_run_speed: float = 400.0 # 最大移動速度
@export var eat_stamina: float # 食べられときのスタミナ回復量
@export var can_kill: bool # 範囲外に出たときに消えるかどうか
@export var point: int # 食べたら獲得できるポイント
@export var sheep: bool = false # 羊かどうか


const RUN: int = 0 # 走るモード
const ESCAPE: int = 1 # 逃げるモード
const DIRECTION_RANGE: float = PI / 6 # 向きを変える時の最大値
const ANIME_DIRECTION_UNIT: float = PI / 2


var now_mode: int = 0
var snake: Node2D # へび
var now_direction: float = 0 # 現在の向き
var now_speed: float = 0 # 現在の速度
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$ActionTimer.start()
	now_direction = change_direction(now_direction)
	now_speed = change_speed()
	print(now_speed)
	print(now_direction)
	now_mode = RUN

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (Comon.is_fading or Comon.is_finish):
		return
	if (now_mode == RUN):
		run(delta, now_direction, now_speed)


#現在の向きを基準に
func change_direction(direction: float) -> float:
	var now_d = direction
	return (randf_range(now_d - DIRECTION_RANGE, now_d + DIRECTION_RANGE))

#速度を変える
func change_speed() -> float:
	return (randf_range(min_run_speed, max_run_speed))

#方向と速度から移動する
func run(delta: float, direction: float, speed: float) -> void:
	var velocity = Vector2.from_angle(direction)
	velocity = velocity.normalized() * speed * delta
	position += velocity
	$AnimatedSprite2D.play()
	if (abs(direction) >= ANIME_DIRECTION_UNIT):
		$AnimatedSprite2D.flip_h = true
	else:
		$AnimatedSprite2D.flip_h = false
	pass

#方向の固定指定
func set_direction(direction: float) -> void:
	now_direction = direction


#へびノードの設定
func set_snake(snake_node: Node2D) -> void:
	snake = snake_node

#毎回アクションの決定
func _on_action_timer_timeout() -> void:
	now_direction = change_direction(now_direction)
	now_speed = change_speed()
