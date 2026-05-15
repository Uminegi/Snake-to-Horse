extends Area2D

signal ChangeScore

const SPEED: float = 300.0 # 移動速度
const EVENT_DASH: float = 1.5 # イベントでのダッシュ時の移動倍率
const ATTACK_SPEED: float = 8.0 # 突進攻撃の移動倍率
const DIREC_1: float = PI / 4
const DIREC_2: float = PI / 4 * 3 # DIREC_1と2の間だったら縦向きにする
const MOVE_H: String = "move_horizontal"
const MOVE_V: String = "move_vertical"
const ATTACK_H: String = "attack_horizontal"
const ATTACK_V: String = "attack_vertical"
const EAT_H: String = "eat_horizontal"
const EAT_V: String = "eat_vertical"
const MAX_DASH_TIME: float = 0.15 # 突進攻撃の時間
const MAX_EAT_TIME: float = 0.08 # 食事時間
const MAX_STAMINA: float = 100.0 # スタミナの最大値
const MIN_DASH_STAMINA: float = 5.0 # ダッシュできる最低のスタミナ
const DASH_STAMINA: float = 30.0 # ダッシュしたら消費するスタミナ
const RECOVERY_SPEED: float = 8.0 # 1秒で回復するスピード


var stamina: float = 0.0 # 突進攻撃のためのスタミナ
var stamina_lock: bool = false # スタミナが0になったら回復するまでダッシュができなくする
var velocity: Vector2 = Vector2.ZERO # 速度
var can_attack: bool = true # 突進攻撃が可能かどうか
var now_attack: bool = false # 現在攻撃中かどうか
var now_dash: bool = false # 現在ダッシュ中かどうか
var now_eat: bool = false # 現在食事中かどうか
var now_direction: int = 0 # 現在向いている向き,右から時計回りに0,1,2,3
const ANGLE_UNIT: float = PI / 2 # 角度の基本単位
var dash_time: float = 0 # ダッシュの長さの時間
var eat_time: float = 0 # 食事時間
var temp_horse_point: int = 0 # 一時的な午ポイント
var temp_sheep_point: int = 0 # 一時的な未ポイント
var temp_stamina: float = 0 # これから回復するスタミナ
var eat_one_shot: bool = false # 食事用のワンショット
var pre_velocity: Vector2 = Vector2.ZERO # 移動したときの速度

@onready var dash_sound: AudioStreamPlayer = $DashSound # ダッシュ時のSE

#初期化処理
func _ready() -> void:
	stamina = MAX_STAMINA
	eat_one_shot = false
	
#毎フレームの処理
func _process(delta: float) -> void:
	if (Comon.is_fading or Comon.is_finish):
		return
	velocity = Vector2.ZERO
	if (now_attack):
		attack(delta)
		dash_time += delta
		if (dash_time >= MAX_DASH_TIME):
			now_attack = false
			$AttackCoolTimer.start()
	elif (now_eat):
		can_attack = false
		if (eat_one_shot):
			eat(delta) # 食事中処理
			eat_one_shot = false

	else:
		#通常の移動
		nomal_move(delta)
		#スタミナ回復処理
		if (stamina != MAX_STAMINA):
			stamina_recovery(delta)

func attack(delta: float) -> void:
	#現在向いてる向きで移動を生成
	velocity = Vector2.from_angle(ANGLE_UNIT * now_direction)
	velocity = velocity.normalized() * SPEED * ATTACK_SPEED
	velocity *= EVENT_DASH if now_dash else 1.0
	position += velocity * delta
	var now_animation: String = $AnimatedSprite2D.animation
	if (now_animation == MOVE_H):
		$AnimatedSprite2D.animation = ATTACK_H
	elif (now_animation == MOVE_V):
		$AnimatedSprite2D.animation = ATTACK_V
	$AnimatedSprite2D.play()


#食事処理:アニメーションと音のみの予定
func eat(delta: float):
	var eat_direction = get_direction()
	print("食事中の向き : " + str(eat_direction))
	if (eat_direction % 2 == 0):
		$AnimatedSprite2D.animation = EAT_H
	else:
		$AnimatedSprite2D.animation = EAT_V
	$AnimatedSprite2D.play()


func nomal_move(delta: float) -> void:
	if (Input.is_action_pressed("move_right")):
		velocity.x += 1
	if (Input.is_action_pressed("move_left")):
		velocity.x -= 1
	if (Input.is_action_pressed("move_down")):
		velocity.y += 1
	if (Input.is_action_pressed("move_up")):
		velocity.y -= 1


	#移動の正規化
	if (velocity.length() > 0):
		velocity = velocity.normalized() * SPEED
		velocity *= EVENT_DASH if now_dash else 1.0 # イベント時の移動速度
		$AnimatedSprite2D.play()
	else:
		$AnimatedSprite2D.stop()
	
	#移動する
	position += velocity * delta
	
	#アニメーション
	var ang = abs(velocity.angle())
	#向き
	if (velocity != Vector2.ZERO):
		pre_velocity = velocity
		if (DIREC_1 <= ang and ang <= DIREC_2):
			$AnimatedSprite2D.animation = MOVE_V
			$AnimatedSprite2D.flip_v = velocity.y < 0
			$CollisionShape2D.rotation = PI / 2
			now_direction = 3 if velocity.y < 0 else 1 # 現在の向き
		else:
			$AnimatedSprite2D.animation = MOVE_H
			$AnimatedSprite2D.flip_h = velocity.x < 0
			$CollisionShape2D.rotation = 0
			now_direction = 2 if velocity.x < 0 else 0 # 現在の向き
#毎秒スタミナを回復する処理
func stamina_recovery(delta: float) -> void:
	#食事中にはダッシュを回復しない
	if (now_eat):
		return
	stamina += RECOVERY_SPEED * delta
	if (stamina >= MAX_STAMINA):
		stamina = MAX_STAMINA
		stamina_lock = false
	pass
#キー入力の処理
func _input(event: InputEvent) -> void:
	#攻撃入力
	if (event.is_action_pressed("attack") and can_attack and not stamina_lock and stamina >= MIN_DASH_STAMINA):
		dash_sound.play()
		now_attack = true
		can_attack = false
		dash_time = 0.0
		stamina -= DASH_STAMINA
		if (stamina <= 0.0):
			stamina = 0.0
			stamina_lock = true


#スタミナのゲッターメソッド
func get_stamina() -> float:
	return stamina

#現在ロック中かどうか
func is_lock() -> bool:
	return stamina_lock

#突進攻撃のクールタイム
func _on_attack_cool_timer_timeout() -> void:
	can_attack = true
	pass # Replace with function body.


#敵が触れたときの処理
func _on_body_entered(body: Node2D) -> void:
	if (body.is_in_group(Comon.GROUPE_HORSES)):
		eat_horse(body)
		body.queue_free()
	elif (body.is_in_group(Comon.GROUPE_SHEEP)):
		eat_sheep(body)
		body.queue_free()

#馬を食べる処理
func eat_horse(horse: Node2D):
	now_eat = true
	eat_one_shot = true
	eat_time = 0
	temp_horse_point += horse.point
	temp_stamina += horse.eat_stamina

#羊を食べる処理
func eat_sheep(sheep: Node2D):
	now_eat = true
	eat_one_shot = true
	eat_time = 0
	temp_sheep_point += sheep.point
	temp_stamina += sheep.eat_stamina

#現在の方向を数値で取得する
func get_direction() -> int:
	if (pre_velocity != Vector2.ZERO):
		var ang = abs(pre_velocity.angle())
		if (DIREC_1 <= ang and ang <= DIREC_2):
			now_direction = 3 if pre_velocity.y < 0 else 1 # 現在の向き
		else:
			now_direction = 2 if pre_velocity.x < 0 else 0 # 現在の向き
		return now_direction
	else:
		return 0


#食べるモーションが終わったら
func _on_animated_sprite_2d_animation_finished() -> void:
	now_eat = false
	Comon.horse_score += temp_horse_point
	Comon.sheep_score += temp_sheep_point
	stamina += temp_stamina
	if (stamina >= MAX_STAMINA):
		stamina = MAX_STAMINA

	stamina_lock = false # 食べたらスタミナのロックを解除する

	temp_horse_point = 0
	temp_sheep_point = 0
	temp_stamina = 0

	can_attack = true
	now_eat = false

	if (now_direction % 2 == 0):
		$AnimatedSprite2D.animation = MOVE_H
	else:
		$AnimatedSprite2D.animation = MOVE_V
	ChangeScore.emit() # スコア更新したときのシグナル
