class_name Player extends CharacterBody2D

## 角色当前的朝向向量。用于确定动画方向（上、下、侧）。初始为 DOWN
var current_direction : Vector2 = Vector2.DOWN

## 玩家的实时输入方向向量。每帧都会根据按键输入更新。初始为 ZERO
var direction : Vector2 = Vector2.ZERO

@onready var state_machine: PlayerStateMacheine = $StateMachine
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var sprite: Sprite2D = $Sprite2D

func _ready() -> void:
	#节点及其所有子节点都进入场景树后，自动装载状态
	state_machine.Initialize(self)
	

## 调用频率: 每帧调用一次(依赖显示器刷新率）;delta 参数: 上一帧到当前帧的时间间隔（秒）;用途: 处理输入、处理与渲染相关、非物理的逻辑
func _process(delta: float) -> void:
	# 获取输入的按键的强度，对于键盘按键，其强度通常是 0（未按下）或 1（已按下）。对于手柄摇杆，其值在 0 到 1 之间。并设置direction
	direction.x = Input.get_action_strength("move_right") - Input.get_action_strength("move_left")
	direction.y = Input.get_action_strength("move_down") - Input.get_action_strength("move_up")
	
	# 对输入进行处理，水平优先，并且忽略对角线方向
	if direction.x != 0:
		direction = Vector2.RIGHT if direction.x > 0 else Vector2.LEFT
	elif direction.y != 0:
		direction = Vector2.DOWN if direction.y > 0 else Vector2.UP
	
	
## 调用频率: 在每个物理步长调用（默认每秒60次，可配置）；delta 参数: 固定值（默认 1/60 秒）；用途: 处理与物理相关的逻辑
func _physics_process(delta: float) -> void:	
	move_and_slide()
	

## 判断此次按键是否改变了方向方量。
## 相同返回 flase，不同返回 true
func HasDirectionChanged() -> bool:
	# 当玩家有输入，但这个输入没有改变角色的主要朝向时，函数会立即返回 false
	if direction == current_direction or  direction == Vector2.ZERO:
		return false
	return true
	

## 更新动画
func UpdateAnimation( state : String ) -> void:
	# 发生方向向量改变，更新当前方向向量
	if HasDirectionChanged():
		current_direction = direction
	if direction.x != 0:
		sprite.flip_h = current_direction.x == -1
	animation_player.play(state + '_' + AnimationDirection() )
	

## 获取现在的方向
## 返回方向字符串
func AnimationDirection() -> String:
	if current_direction == Vector2.DOWN:
		return "down"
	elif current_direction == Vector2.UP:
		return "up"
	else:
		return "side"
	
