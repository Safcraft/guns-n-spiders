extends Area2D

const SPEED = 500

var direction
@export var damage = 20

func _ready() -> void:
	
	var mousepos = get_global_mouse_position()
	direction = (mousepos-global_position).normalized()
	$Timer.start()
	

func _process(delta: float) -> void:
	global_position += (direction * SPEED * delta)



func _on_timer_timeout() -> void:
	queue_free()




func _on_body_entered(body: Node2D) -> void:
	if body.has_method('takedmg'):
		body.takedmg(damage)
	queue_free()
