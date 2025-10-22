extends Area2D

class_name Paddle

var interval: float
var PADDLE_SPEED: float


# Called when the node enters the scene tree for the first time.
func _ready():
	await get_tree().process_frame
	interval =  %GameTimer.wait_time
	PADDLE_SPEED = (Game.vp_rect.end.x - Game.vp_rect.position.x) / interval


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	position.x = position.x + (Input.get_axis("move_left","move_right") * PADDLE_SPEED * delta)
	position.x = clampf(position.x, Game.vp_rect.position.x,  Game.vp_rect.end.x)


func _on_paddle_area_entered(_area):
	print("%s:: Hit something" % [name])
	pass # Replace with function body.
