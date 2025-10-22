extends Node2D

class_name Game

static var vp_rect: Rect2 

const EXPLODE = preload("res://assets/explode.wav")
const GEM = preload("res://Scenes/Gem/Gem.tscn")

@onready var rng = RandomNumberGenerator.new()
@onready var game_timer: Timer = %GameTimer
@onready var paddle: Paddle = %Paddle
@onready var score_sound = %ScoreSound
@onready var background_music = %BackgroundMusic
@onready var score_board = $ScoreBoard

var _score: int = 0


func _ready() -> void:
	update_vp()
	get_viewport().size_changed.connect(update_vp)
	spawn_gem()
	
	
func update_vp() -> void:
	vp_rect = get_viewport_rect()
	

func spawn_gem() -> void:
	var new_gem: Gem = GEM.instantiate()
	new_gem.position = Vector2(rng.randi_range(vp_rect.position.x+Globals.MARGIN, vp_rect.end.x-Globals.MARGIN), -Globals.MARGIN)
	new_gem.off_screen.connect(_on_gem_off_screen)
	add_child(new_gem)
	print("%s:: Gem Spawned" % [name])
	
func stop_all() -> void:
	background_music.stop()
	background_music.stream = EXPLODE
	background_music.play()
	
	game_timer.stop()
	paddle.set_process(false)
	for child in get_children():
		if child is Gem:
			child.set_process(false)
	
	
func log_score() -> void:
	_score += 1
	score_board.text = "%03d" % _score
	
## SIGNAL INVOCATIONS
func _on_paddle_area_entered(area: Area2D):
	print("%s:: Something hit Paddle" % [name])
	if area is Gem:
		print("%s:: Gem hit Paddle" % [name])
		log_score()
		
		if not score_sound.playing:
			score_sound.position = area.position
			score_sound.play()


func _on_gem_off_screen():
	print("%s:: GAME OVER" % [name])
	stop_all()


func _on_timer_timeout():
	print("%s:: timer timed out" % [name])
	spawn_gem()
