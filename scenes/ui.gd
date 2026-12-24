extends Control

var maxlives = 4
@onready var lives = maxlives
@onready var score = 0

var maxshots = 5
@onready var shots = maxshots

var heart_sprite_bbcode = "[img height=1.2em]res://assets/sprites/ui/heart.png[/img]"
var bullet_sprite_bbcode = "[img height=1.2em]res://assets/sprites/ui/bullet.png[/img]"

func _ready():
	SIGNALS.level_change.connect(_on_level_change)
	SIGNALS.bullet_hits_shaker.connect(_on_bullet_hits_shaker)
	SIGNALS.shaker_hits_player.connect(_on_shaker_hits_player)
	SIGNALS.spawn_bullet.connect(_do_ammo_change)
	SIGNALS.reload_gun.connect(_do_ammo_reload)
	SIGNALS.game_restart.connect(_on_game_restart)
	
	var livesleft = ""
	for i in range(1,lives+1) :
		livesleft = livesleft+heart_sprite_bbcode
	$lives.text =  livesleft

	var shotsleft = ""
	for i in range(1,shots+1) :
		shotsleft = shotsleft+bullet_sprite_bbcode
	$ammo.text =  shotsleft

func _process(delta: float) -> void:
	$crosshair.position = get_global_mouse_position()-self.position
	
func _do_ammo_change(spawn_position:Vector2, spawn_rotation:float, spawn_speed:float):
	shots -= 1
	
	var shotsleft = ""
	for i in range(1,shots+1) :
		shotsleft = shotsleft+bullet_sprite_bbcode
	$ammo.text =  shotsleft
	
func _do_ammo_reload() -> void:
	shots = maxshots
	
	var shotsleft = ""
	for i in range(1,shots+1) :
		shotsleft = shotsleft+bullet_sprite_bbcode
	$ammo.text =  shotsleft
	
func _on_level_change(new_level) -> void:
	var prefix = ""
	var suffix = ""
	if new_level > 5:
		prefix = prefix + "[pulse]"
		suffix = "[/pulse]" + suffix
	
	if new_level > 10:
		prefix = prefix + "[wave]"
		suffix = "[/wave]" + suffix
	
	if new_level > 15:
		prefix = prefix + "[rainbow]"
		suffix = "[/rainbow]" + suffix
		
	if new_level > 15:
		prefix = prefix + "[shake]"
		suffix = "[/shake]" + suffix
		
	$level.text = "Level " + prefix + str(new_level) + suffix
	
func _on_bullet_hits_shaker() -> void:
	score += 1
	var prefix = ""
	var suffix = ""
	if score > 10:
		prefix = prefix + "[pulse]"
		suffix = "[/pulse]" + suffix
	
	if score > 20:
		prefix = prefix + "[wave]"
		suffix = "[/wave]" + suffix
	
	if score > 30:
		prefix = prefix + "[rainbow]"
		suffix = "[/rainbow]" + suffix
		
	if score > 40:
		prefix = prefix + "[shake]"
		suffix = "[/shake]" + suffix
		
	$score.text = "Score: " + prefix + str(score) + suffix
	

func _on_shaker_hits_player() -> void:
	lives -= 1
	var prefix = ""
	var suffix = ""
	
	if lives < 2:
		prefix = prefix + "[shake]"
		suffix = "[/shake]" + suffix
		
	var livesleft = ""
	for i in range(1,lives+1) :
		livesleft = livesleft+heart_sprite_bbcode
	
	$lives.text = prefix + livesleft + suffix
	
	if lives <= 0:
		SIGNALS.emit_signal("game_over")


func _on_gameovertry_pressed() -> void:
	SIGNALS.emit_signal("game_restart")

func _on_gameoverquit_pressed() -> void:
	get_tree().quit() 

func _on_pause_continue_pressed() -> void:
	SIGNALS.emit_signal("unpause")

func _on_pause_quit_pressed() -> void:
	get_tree().quit() 
	
func _on_game_restart() -> void:

	_do_ammo_reload()
	
	lives = maxlives
	var prefix = ""
	var suffix = ""
	var livesleft = ""
	for i in range(1,lives+1) :
		livesleft = livesleft+heart_sprite_bbcode
	$lives.text = prefix + livesleft + suffix
	
	score = -1
	_on_bullet_hits_shaker()
	
