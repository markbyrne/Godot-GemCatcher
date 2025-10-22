extends Area2D

class_name Gem

signal off_screen()


# Called when the node enters the scene tree for the first time.
func _ready():
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	position.y += Globals.GEM_SPEED * delta
	
	if position.y > Game.vp_rect.end.y:
		print("%s:: Hit floor" % [name])
		off_screen.emit()
		_die()
	
func _die():
	print("%s:: _die()" % [name])
	set_process(false)
	queue_free()


func _on_area_entered(_area):
	print("%s:: Hit something" % [name])
	_die()
