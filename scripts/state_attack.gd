class_name State_Attack extends State

# @export 使 攻击音效 在 Inspector 面板中可见和可编辑。
@export var attack_sound : AudioStream
# 增加一个可视化的滑块，可设定攻击减速大小
@export_range(1,20,0.5) var decelerate_speed : float = 5.0

@onready var animation_player: AnimationPlayer = $"../../AnimationPlayer"
@onready var attack_animation_player: AnimationPlayer = $"../../Sprite2D/AttackEffectSprite/AttackAnimationPlayer"
@onready var attack_effect_sprite: Sprite2D = $"../../Sprite2D/AttackEffectSprite"
@onready var sprite_2d: Sprite2D = $"../../Sprite2D"
@onready var audio_stream_player: AudioStreamPlayer2D = $"../../Audio/AudioStreamPlayer2D"

## 标记是否处于攻击状态，处于为 true，默认为 false
var attacking : bool = false

@onready var idle: State = $"../Idle"
@onready var walk: State = $"../Walk"


func _ready() -> void:
	pass

func Enter() -> void:
	player.UpdateAnimation("attack")
	# 补充，子类跟随父类
	attack_effect_sprite.flip_h = sprite_2d.flip_h
	attack_animation_player.play("attack_" + player.AnimationDirection())
	# 监测动画，动画完成时才将 attacking 置为 false
	animation_player.animation_finished.connect(EndAttack)
	
	# 解耦和增强复用性
	audio_stream_player.stream = attack_sound
	audio_stream_player.pitch_scale = randf_range( 0.9, 1.1 )
	audio_stream_player.play()
	
	attacking = true

func Exit() -> void:
	# 在离开状态时断开信号连接，消除错误
	animation_player.animation_finished.disconnect(EndAttack)
	attacking = false

## 该函数在每帧更新时被调用，主要负责检查状态转换的条件。应不应该转换
func Process( _delta : float) -> State:
	# 判断是否要更新动画，更新什么动画
	if attacking == false :
		if player.direction == Vector2.ZERO : 
			return idle
		else :
			return walk
	return null
	
## 该函数在每个物理步长中被调用，主要负责处理实际的物理移动。
func PhysicsProcess( _delta : float) -> State:
	player.velocity = player.velocity - player.velocity * decelerate_speed * _delta
	return null

func HandleInput( _event:  InputEvent) -> State:
	return null
	
func EndAttack( _newAnimName : String ) -> void:
	attacking = false
