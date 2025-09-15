# 这个脚本定义了所有具体状态的通用结构。

# class_name State: 这一行给脚本定义了一个全局可识别的类名 State。这意味着你可以在任何其他脚本中通过 State.new() 来创建它的新实例，或者在类型提示中使用 State。
# extends Node: 这个脚本继承自 Godot 的 Node 类，因此它可以被添加到场景树中，并拥有 Node 的所有基本功能，比如接收信号和管理子节点。
class_name State extends Node

# 定义一个静态变量 player ，它属于 State 这个类本身，而不是某个特定的 State 实例。所有继承 State 的子类都会共享这个 player 变量。
static var player: Player

func _ready() -> void:
	pass

## 当玩家进入这个状态时会做什么？
func Enter() -> void:
	pass

## 当玩家退出这个状态时会做什么？
func Exit() -> void:
	pass

## 当玩家在这个状态时，每帧会做什么?
func Process( _delta : float) -> State:
	return null

## 当玩家在这个状态时，每物理步长会做什么?
func PhysicsProcess( _delta : float) -> State:
	return null

## 当玩家输入特定字符时会触发什么？
func HandleInput( _event:  InputEvent) -> State:
	return null
