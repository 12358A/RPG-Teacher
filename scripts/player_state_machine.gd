class_name PlayerStateMacheine extends Node

var states : Array[State]

## 记录上一个状态（State），方便在需要时回退或进行某些逻辑判断
var previa_state : State
## 记录当前激活的状态（State）。这是状态机的核心，所有的行为都由它来决定。
var current_state : State

## 这三个函数是状态机的主要驱动器。它们通过调用 current_state 中的同名方法来执行当前状态的逻辑。
func _process(delta: float) -> void:
	ChangeState(current_state.Process(delta))
	pass

func _physics_process(delta: float) -> void:
	ChangeState(current_state.PhysicsProcess(delta))
	pass

func _unhandled_input(event: InputEvent) -> void:
	ChangeState( current_state.HandleInput(event) )
	pass

## 这是状态转换的核心逻辑。当状态机的 _process 等函数返回一个新状态时，这个函数就会被调用。
func ChangeState( new_state : State ) -> void :
	# 检查新状态是否为空，或者是否与当前状态相同
	if new_state == null or new_state == current_state:
		return
	# 如果当前状态不为空，，它会调用当前状态的 Exit() 方法，执行清理工作，比如停止动画。
	if current_state:
		current_state.Exit()
	
	# 更新状态，并调用新状态的 Enter 方法
	previa_state = current_state
	current_state = new_state
	current_state.Enter()
	
## 自动配置和启动状态机
## 接收从函数调用者那里传来的玩家实例
func Initialize( _player : Player) -> void :
	# 自动收集所有状态，只要是状态机的子节点
	states = []
	for child in get_children():
		if child is State:
			states.append(child)

	# 初始化并启动状态机
	if states.size() > 0:
		#将玩家引用传递给第一个状态
		states[0].player = _player
		#切换到第一个状态
		ChangeState(states[0])
		
