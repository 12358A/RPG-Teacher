# 实现了单一职责原则：只关心空闲状态下的所有逻辑。
# 它负责在进入时播放空闲动画，在没有输入时让玩家停止，并在检测到输入时提供一个指向 Walk 状态的引用，以便状态机进行切换。
class_name State_Idle extends State
@onready var walk: State = $"../Walk"
@onready var attack: State = $"../Attack"


func _ready() -> void:
	pass

## 角色进入空闲状态时被调用的函数，播放闲置动画
func Enter() -> void:
	player.UpdateAnimation("idle")

func Exit() -> void:
	pass

## 在检测到方向向量不为零向量时返回 Walk 状态。
func Process( _delta : float) -> State:
	if player.direction != Vector2.ZERO:
		return walk
	return null

## 设置速度向量
func PhysicsProcess( _delta : float) -> State:
	player.velocity = Vector2.ZERO
	return null

func HandleInput( _event:  InputEvent) -> State:
	if _event.is_action_pressed("attack"):
		return attack
	return null
