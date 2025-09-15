class_name State_Walk extends State
# @export 让这个变量在 Godot 编辑器的检视器（Inspector）面板中可见和可编辑。
@export var move_speed : float = 200.0

@onready var idle: State = $"../Idle"
@onready var attack: State = $"../Attack"

func _ready() -> void:
	pass

func Enter() -> void:
	player.UpdateAnimation("walk")

func Exit() -> void:
	pass


func Process( _delta : float) -> State:
	if player.direction == Vector2.ZERO:
		return idle
	# 不可缺少，每帧都要判断方向是否改变， Enter只在进入（切换状态）时调用一次。如果同时按两个方向键，松开一个，可能不会转换方向。
	if player.HasDirectionChanged():
		player.UpdateAnimation("walk")
	return null
	
func PhysicsProcess( _delta : float) -> State:
	player.velocity = player.direction * move_speed
	return null

func HandleInput( _event:  InputEvent) -> State:
	if _event.is_action_pressed("attack"):
		return attack
	return null
