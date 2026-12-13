extends Control

onready var game_scene = preload("res://game/game.tscn")
onready var settings_menu = get_parent().get_node("SettingsMenu")
onready var singleplayer_menu = get_parent().get_node("SingleplayerMenu")

#SingleplayerMenu
onready var worlds : Node = $"%WorldContainer"


func _on_Full_screen_toggled(full_screen):
	if full_screen:
		OS.window_borderless = true
		OS.window_fullscreen = true
	else:
		OS.window_borderless = false
		OS.window_fullscreen = false


func _on_ButtonExit_pressed():
	get_tree().quit()


func _on_ButtonPlay_pressed():
	get_tree().change_scene_to(game_scene)


func _on_ButtonSettings_pressed():
	settings_menu.popup()

# Нужно сделать менеджер звуков
func _on_Sound_toggled(button_pressed):
	pass

# нужно написать функцию поиска серверов и их обновления
func load_servers():
	pass


func _on_ButtonSinglplayer_pressed():
	singleplayer_menu.popup()

# В создании мира нужно заменить создающуюся кнопку на кнопку которая будет загружать мир при нажатии 
func _on_ButtonCreateNewWorld_pressed():
	var new_world_name = singleplayer_menu.get_node("NewWorldName").text.strip_edges()

	if new_world_name == "":
		return

	for world in worlds.get_children():
		if world.name == new_world_name:
			return

	var new_world = Button.new()
	new_world.name = new_world_name
	new_world.text = new_world_name
	worlds.add_child(new_world)
