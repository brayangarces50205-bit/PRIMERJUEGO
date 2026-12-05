extends CanvasLayer

# Notifies `Main` node that the button has been pressed
signal start_game

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func show_message(text):
	$message.text = text
	$message.show()
	$messagetimer.start()

func show_game_over():
	show_message("Game Over")
	# Wait until the MessageTimer has counted down.
	await $messagetimer.timeout

	$message.text = "Dodge the Creeps!"
	$message.show()
	# Make a one-shot timer and wait for it to finish.
	await get_tree().create_timer(1.0).timeout
	$startbutton.show()

func update_score(score):
	$scorelabel.text = str(score)

func _on_startbutton_pressed() -> void:
	$startbutton.hide()
	start_game.emit()

func _on_messagetimer_timeout() -> void:
	$message.hide()
