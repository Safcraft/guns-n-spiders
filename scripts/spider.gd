extends CharacterBody2D

var SPEED = 100
var health = 80:
	set(value):
		health=clamp(value,0,80)
var damage=30

var is_dead = false
var direction
@onready var player: CharacterBody2D = $'../Player'
@onready var shadow: AnimatedSprite2D = $shadow
@onready var bw_waves:Timer = $'../BetweenWaves'

func _physics_process(delta: float) -> void:
	if not is_dead:
		direction = (player.global_position - global_position).normalized()
		velocity = direction * SPEED
		move_and_slide()
		look_at(player.global_position)
		rotate(-PI/2)
		
		shadow.global_position = global_position - Vector2(-2,-2)
	

func takedmg(amount):
	if not is_dead:
		health-=amount
		modulate=Color(1.0, 0.0, 0.0, 1.0)
		await get_tree().create_timer(0.05).timeout
		modulate=Color(1.0, 1.0, 1.0, 1.0)
		if health==0:
			die()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.has_method('takedmg') and not is_dead:
		body.takedmg(damage)

func die():
	is_dead = true
	velocity=Vector2(0,0)
	queue_free()
	get_parent().reduce_spiders()
	
