extends Node

@export var mob_scene: PackedScene
var score

func game_over() -> void:
	$Startimer.stop()
	$Scoretimer.stop()
	$mobtimer.stop()
	$HUD.show_game_over()
	$Music.stop()
	$DeathSound.play()

func new_game() -> void:
	score = 0
	$Player.start($Starposition.position)
	$Startimer.start()
	$HUD.update_score(score)
	$HUD.show_message("¡Prepárate!")
	get_tree().call_group("mobs", "queue_free")
	$Music.play()

func _on_mob_timer_timeout():
	var mob = mob_scene.instantiate()
	var mob_spawn_location = $mobpath/MobSpawnLocation
	mob_spawn_location.progress_ratio = randf()
	mob.position = mob_spawn_location.position
	var direction = mob_spawn_location.rotation + PI / 2
	direction += randf_range(-PI / 4, PI / 4)
	mob.rotation = direction
	var velocity = Vector2(randf_range(150.0, 250.0), 0.0)
	mob.linear_velocity = velocity.rotated(direction)
	add_child(mob)

func _on_scoretimer_timeout() -> void:
	score += 1
	$HUD.update_score(score)

func _on_startimer_timeout() -> void:
	$mobtimer.start()
	$Scoretimer.start()
