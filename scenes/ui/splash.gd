extends Control

var opacity_tween: Tween
signal button_pressed

func _ready() -> void:
	# logo
	$logo.visible 		= true
	$story.visible 		= false
	$controls.visible 	= false
	fade_in(.25)
	await get_tree().create_timer(1).timeout
	fade_out(.25)
	await get_tree().create_timer(.5).timeout
	
	# story
	$logo.visible 		= false
	$story.visible 		= true
	$controls.visible 	= false
	fade_in(.25)
	await button_pressed
	fade_out(.25)
	await get_tree().create_timer(.5).timeout
	
	# controls
	$logo.visible 		= false
	$story.visible 		= false
	$controls.visible 	= true
	fade_in(.25)
	await button_pressed
	fade_out(.25)
	await get_tree().create_timer(.5).timeout
	
	await get_tree().create_timer(1).timeout
	get_tree().change_scene_to_file("res://scenes/main.tscn")

func _input(event: InputEvent) -> void:
	if event.is_pressed():
		button_pressed.emit()

func fade_in(dur)->void:
	opacity_tween = create_tween().set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_SINE)
	opacity_tween.tween_property($faderthingy, "self_modulate:a", 0, dur)

func fade_out(dur)->void:
	opacity_tween = create_tween().set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_SINE)
	opacity_tween.tween_property($faderthingy, "self_modulate:a", 1, .25)
