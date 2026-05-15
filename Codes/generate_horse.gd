extends Node2D

@export var Camera_node: Node2D
@export var Main_node: Node2D
@export var Snake: Node2D
@export var nomarl_horse: PackedScene # 普通のうま
@export var rare_horse: PackedScene # レア馬
@export var big_horse: PackedScene
@export var sheep: PackedScene

const SPAWN_NORMAL = 0.93
const SPAWN_BIG = 0.05

var can_spawn: bool = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$GenerateTimer.start()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position = Camera_node.position
	pass


#生成する
func _on_generate_timer_timeout() -> void:
	if (Comon.is_fading or Comon.is_finish):
		return
	#確率で馬を選ぶ
	if (can_spawn):
		var select_horse = randf()
		if (select_horse <= SPAWN_NORMAL):
			spawn(nomarl_horse)
		elif (select_horse <= SPAWN_NORMAL + SPAWN_BIG):
			spawn(big_horse)

		else:
			spawn(rare_horse)
		pass # Replace with function body.

#生成する
func spawn(mob_scene: PackedScene):
	var mob = mob_scene.instantiate() # シーンのインスタンス化
	var generete_location = $GeneratePath/GeneratePathFllow #
	generete_location.progress_ratio = randf()

	mob.position = generete_location.global_position
	var mob_center_vector = position - mob.position
	

	mob.set_direction(mob_center_vector.angle())
	mob.set_snake(Snake)
	Main_node.add_child(mob)


func _on_kill_zone_body_entered(body: Node2D) -> void:
	print("エリアから離れた")
	if (body.is_in_group(Comon.GROUPE_HORSES)):
		if (body.can_kill):
			body.queue_free()
			print("午を消した")
