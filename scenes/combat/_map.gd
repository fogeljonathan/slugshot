extends Node2D

@export var _bullet : PackedScene
@export var _shaker : PackedScene
@export var _goop : PackedScene

@export var shaker_spawn_delay_ms = 2000
@export var shaker_spawn_delay_speedup_percent = .1
@export var shaker_spawn_delay_speedup_interval_ms = 5000
var time_since_shaker_spawn_ms = 0
var time_since_shaker_spawn_speedup = 0
@onready var level = 0
var game_time = 0

func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
	SIGNALS.spawn_bullet.connect(_on_spawn_bullet)
	SIGNALS.spawn_goop.connect(_on_spawn_goop)
	SIGNALS.game_restart.connect(_on_game_restart)
	
func _process(delta: float) -> void:
	if Time.get_ticks_msec() - time_since_shaker_spawn_ms > shaker_spawn_delay_ms:
			time_since_shaker_spawn_ms = Time.get_ticks_msec()
			spawn_shaker(1)
			
	if Time.get_ticks_msec() - time_since_shaker_spawn_speedup > shaker_spawn_delay_speedup_interval_ms:
		time_since_shaker_spawn_speedup = Time.get_ticks_msec()
		shaker_spawn_delay_ms *= 1 - shaker_spawn_delay_speedup_percent
		level += 1
		SIGNALS.level_change.emit(level)

func _on_spawn_bullet(spawn_position: Vector2, spawn_rotation: float, spawn_speed: float) -> void:
	var b = _bullet.instantiate()
	b.position = spawn_position
	b.rotation = spawn_rotation
	b.linear_velocity = Vector2(spawn_speed * cos(spawn_rotation), spawn_speed * sin(spawn_rotation))
	get_node("bullets").add_child(b)
	SIGNALS.spawn_muzzle_flash.emit()

func spawn_shaker(count):
	for n in range(count): 
		var s = _shaker.instantiate()
		s.position = Vector2(randi_range(0, get_viewport().size.x), randi_range(0, get_viewport().size.y))
		var player_keepout_rad = 50
		while (s.position - self.get_parent().get_child(2).global_position).length() < player_keepout_rad:
			s.position = Vector2(randi_range(0, get_viewport().size.x), randi_range(0, get_viewport().size.y))
		get_node("shakers").add_child(s)
	
func _on_spawn_goop(pos, thisscale):
	var b = _goop.instantiate()
	b.position = pos
	b.rotation = randf_range(0,PI)
	b.scale = Vector2(thisscale,thisscale)
	
	get_node("bullets").add_child(b)

func _on_game_restart():
	# despawn bullets
	var bullets_node = get_node("bullets")
	for child in bullets_node.get_children():
		child.queue_free()
	
	var shakers_node = get_node("shakers")
	for child in shakers_node.get_children():
		child.queue_free()
		
	level = 0
	SIGNALS.level_change.emit(level)
	shaker_spawn_delay_ms = 2000
