
extends KinematicBody2D

export var speed := 180.0

var velocity := Vector2.ZERO

onready var animation = $AnimatedSprite


func _physics_process(delta):
	# Получаем направление движения
	var direction = Vector2.ZERO

	direction.x = Input.get_action_strength("move_right") - Input.get_action_strength("move_left")
	direction.y = Input.get_action_strength("move_down") - Input.get_action_strength("move_up")

	# Нормализуем диагональное движение
	direction = direction.normalized()

	# Передвижение
	velocity = direction * speed
	velocity = move_and_slide(velocity)

	# Поворот к курсору
	look_at(get_global_mouse_position())
	rotation -= PI / 2
	
	# Анимация
	if direction != Vector2.ZERO:
		animation.play("walk")
	else:
		animation.stop()
		animation.frame = 0
