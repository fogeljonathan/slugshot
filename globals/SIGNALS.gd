extends Node

# saving

# menus

# arena

signal spawn_bullet(spawn_position:Vector2, spawn_rotation:float, spawn_speed:float)
signal spawn_goop(spawn_position:Vector2, scale)
signal spawn_muzzle_flash()
signal reload_gun()

signal shaker_hits_player()
signal bullet_hits_shaker()

signal level_change(n)

signal pause()
signal unpause()
signal game_over()
signal game_restart()
