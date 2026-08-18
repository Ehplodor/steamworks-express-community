@tool
extends EditorPlugin

const AUTOLOAD_NAME: String = "SteamManager"
const AUTOLOAD_PATH: String = "res://addons/steamworks_express/steam_manager.gd"

func _enter_tree() -> void:
	add_autoload_singleton(AUTOLOAD_NAME, AUTOLOAD_PATH)
	print("SteamWorks Express: Registered Autoload Singleton 'SteamManager'.")

func _exit_tree() -> void:
	remove_autoload_singleton(AUTOLOAD_NAME)
	print("SteamWorks Express: Unregistered Autoload Singleton 'SteamManager'.")
