extends Node2D

var spider = preload("res://scenes/spider.tscn")
var curr_wave = 1

@export var no_of_spiders=0
@onready var between_waves: Timer = $BetweenWaves
var new_spider

func reduce_spiders():
	no_of_spiders-=1
	if no_of_spiders==0:
		curr_wave+=1
		$"UI/Wave".text = "Wave: "+str(curr_wave)
		between_waves.start()
		
	
func manage_waves():
	for i in range(2*curr_wave+1):
		spawn(edge())
		no_of_spiders+=1

func _ready():
	between_waves.start()
	
func edge():
	match randi_range(1,4):
		1:
			return Vector2(randi_range(270,-270),randi_range(-100,-130))
		2:
			return Vector2(randi_range(270,-270),randi_range(100,130))
		3:
			return Vector2(randi_range(-230,-260),randi_range(-130,130))
		4:
			return Vector2(randi_range(230,260),randi_range(-130,130))

func spawn(pos):
	new_spider = spider.instantiate()
	new_spider.position = pos
	add_child(new_spider)



func _on_between_waves_timeout() -> void:
	manage_waves()
