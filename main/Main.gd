extends Node

export (PackedScene) var Apple


export(int) var playtime

var level
var score
var time_left
var screensize
var playing = false


func _ready():
	randomize()
	screensize = get_viewport().get_visible_rect().size
	$Player.screensize = screensize
	$Player.hide()
	
	$MusicPlayer.play()
	new_game()
	
	
func new_game():
	playing = true
	level = 1
	score = 0
	$ScoreLabel.text = "Puntaje: 0"
	
	time_left = playtime
	apple_spawn()
	$Player.start($PlayerStart.position)
	$Player.show()
	$GameTimer.start()
	
	
func apple_spawn():
	for i in 3 + level:
		var apple = Apple.instance()
		$AppleContainer.add_child(apple)
		apple.screensize = screensize

		# Generar posición aleatoria lejos del Player
		var pos = Vector2(
			rand_range(0, screensize.x),
			rand_range(0, screensize.y)
		)

		# Evitar que aparezcan demasiado cerca del jugador
		while pos.distance_to($Player.position) < 150:
			pos = Vector2(
				rand_range(0, screensize.x),
				rand_range(0, screensize.y)
			)

		# Evitar que aparezcan muy cerca de otras frutas
		for other in $AppleContainer.get_children():
			if other != apple and pos.distance_to(other.position) < 60:
				pos = Vector2(
					rand_range(0, screensize.x),
					rand_range(0, screensize.y)
				)

		apple.position = pos

func _on_Player_fruit_collected():
	score+=1
	$ScoreLabel.text="Puntaje: " +str(score)			
