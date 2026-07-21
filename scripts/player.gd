extends CharacterBody2D

var bulletscn = preload("res://scenes/bullet.tscn")
var canshoot = true
var is_dead = false

@onready var pos: Marker2D = $Marker2D
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var shadow: AnimatedSprite2D = $shadow


var health = 100:
	set(value):
		health=clamp(value,0,100)

const SPEED = 170

func shoot():
	if not is_dead:
		var bullet = bulletscn.instantiate()
		bullet.global_position = pos.global_position
		bullet.global_rotation = pos.global_rotation
		get_parent().add_child(bullet)
		
		sprite.play("shooting")
	
func get_input():
	if not is_dead:
		var direction = Input.get_vector("left","right","up","down")
		velocity = direction*SPEED
	
func _physics_process(delta: float) -> void:
	
	if not is_dead:
		if Input.is_action_pressed("shoot") and canshoot:
			shoot()
			canshoot = false
			$firerate.start()
		
		#HANDLE MOVEMENT AND ROTATION
		get_input()
		move_and_slide()
		look_at(get_global_mouse_position())
		rotate(PI/2)
		shadow.global_position = global_position - Vector2(-2,-2)
	else:
		if Input.is_action_just_pressed("shoot"):
			get_tree().reload_current_scene()
			Engine.time_scale=1
			health = 100


func _on_firerate_timeout() -> void:
	canshoot=true

func die():
	is_dead = true
	Engine.time_scale=0.1
	$"../UI/Game over".visible = true
	$"../UI/Label".visible = true
	
func takedmg(amount):
	if not is_dead:
		health-=amount
		sprite.play("hit")
		$"../UI/HealthBar".value = health
	if health==0:
		die()
