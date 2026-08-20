# ==============================================================================
# SteamWorks Express for Godot 4
# File: res://addons/steamworks_express/steam_manager.gd
# Version: 1.0.1
# Description: Ultra-lightweight, zero-overhead GDScript wrapper around Steam API.
# Features: Dynamic init, cached callbacks loop, Achievements, Stats, Cloud Save, Rich Presence.
# License: MIT
# ==============================================================================
extends Node

const VERSION: String = "1.0.1"

# --- SIGNALS ---
signal steam_initialized(success: bool, persona_name: String)
signal achievement_unlocked(achievement_name: String)
signal stat_updated(stat_name: String, new_value: int)
signal cloud_save_completed(file_name: String, success: bool)
signal overlay_toggled(active: bool)

# --- CONFIGURATION & STATE ---
@export var app_id: int = 480
@export var auto_initialize: bool = true

var is_steam_initialized: bool = false
var is_mock_mode: bool = false
var steam_id: int = 0
var persona_name: String = "Offline User"

# Internal caches and mock storage
var _mock_achievements: Dictionary = {}
var _mock_stats: Dictionary = {}
var _mock_cloud_files: Dictionary = {}
var _steam_ref: Object = null
var _has_run_callbacks: bool = false

func _ready() -> void:
	if auto_initialize:
		initialize_steam()

func _notification(what: int) -> void:
	# Automatically flush stats and achievements to Steam servers upon game exit or cleanup
	if what == NOTIFICATION_WM_CLOSE_REQUEST or what == NOTIFICATION_PREDELETE:
		if is_steam_initialized and _steam_ref != null:
			store_stats()

func _process(_delta: float) -> void:
	# Cached method execution eliminates reflection overhead every frame (60-240 FPS)
	if _has_run_callbacks:
		_steam_ref.run_callbacks()

# ==============================================================================
# 1. INITIALIZATION & CALLBACKS
# ==============================================================================

## Initializes the Steam API connection safely with offline fallback.
func initialize_steam(custom_app_id: int = -1) -> bool:
	if custom_app_id > 0:
		app_id = custom_app_id
		
	# Check if GodotSteam singleton or class exists in current engine build
	if Engine.has_singleton("Steam"):
		_steam_ref = Engine.get_singleton("Steam")
	elif ClassDB.class_exists("Steam"):
		var global_steam = Callable(Engine, "get_singleton").call("Steam") if Engine.has_singleton("Steam") else null
		_steam_ref = global_steam

	if _steam_ref == null and Engine.has_meta("Steam"):
		_steam_ref = Engine.get_meta("Steam")

	# If Steam GDScript binding is available, proceed with Steamworks initialization
	if _steam_ref != null:
		var init_result = _try_steam_init()
		if init_result:
			is_steam_initialized = true
			is_mock_mode = false
			_has_run_callbacks = _steam_ref.has_method("run_callbacks")
			_fetch_user_info()
			_connect_steam_callbacks()
			print("[SteamWorks Express v%s] Successfully initialized Steam API (AppID: %d)" % [VERSION, app_id])
			steam_initialized.emit(true, persona_name)
			return true

	# Fallback to Mock/Offline mode (prevents crashes when running without GodotSteam)
	is_steam_initialized = false
	is_mock_mode = true
	_has_run_callbacks = false
	persona_name = "Dev User (Mock Mode)"
	print("[SteamWorks Express v%s] GodotSteam not detected or Steam closed. Running in MOCK/OFFLINE mode." % VERSION)
	steam_initialized.emit(false, persona_name)
	return false

func _try_steam_init() -> bool:
	if _steam_ref == null:
		return false

	# Support steamInitEx (GodotSteam 4.x+) or legacy steamInit
	if _steam_ref.has_method("steamInitEx"):
		var result: Dictionary = _steam_ref.steamInitEx(false, app_id)
		var status: int = result.get("status", 0)
		return status == 0 or status == 1
	elif _steam_ref.has_method("steamInit"):
		var status = _steam_ref.steamInit(false, app_id)
		if typeof(status) == TYPE_DICTIONARY:
			return status.get("status", 0) == 0 or status.get("status", 0) == 1
		elif typeof(status) == TYPE_BOOL:
			return status
		elif typeof(status) == TYPE_INT:
			return status == 0 or status == 1
	return false

func _fetch_user_info() -> void:
	if _steam_ref == null:
		return
	if _steam_ref.has_method("getSteamID"):
		steam_id = _steam_ref.getSteamID()
	if _steam_ref.has_method("getPersonaName"):
		persona_name = _steam_ref.getPersonaName()
	if _steam_ref.has_method("requestCurrentStats"):
		_steam_ref.requestCurrentStats()

func _connect_steam_callbacks() -> void:
	if _steam_ref == null:
		return
	# Connect overlay signal if available with multi-signature safety
	if _steam_ref.has_signal("overlay_toggled"):
		if not _steam_ref.overlay_toggled.is_connected(_on_overlay_toggled):
			_steam_ref.overlay_toggled.connect(_on_overlay_toggled)
	# Connect stats received signal if available
	if _steam_ref.has_signal("current_stats_received"):
		if not _steam_ref.current_stats_received.is_connected(_on_current_stats_received):
			_steam_ref.current_stats_received.connect(_on_current_stats_received)
	elif _steam_ref.has_signal("user_stats_received"):
		if not _steam_ref.user_stats_received.is_connected(_on_current_stats_received):
			_steam_ref.user_stats_received.connect(_on_current_stats_received)

func _on_overlay_toggled(active: bool, _user_active: bool = false) -> void:
	overlay_toggled.emit(active)

func _on_current_stats_received(_game_id: int = 0, _result: int = 0, _user_id: int = 0) -> void:
	_fetch_user_info()

# ==============================================================================
# 2. ACHIEVEMENTS & STATS
# ==============================================================================

## Unlocks an achievement by API name.
func unlock_achievement(api_name: String) -> bool:
	if is_steam_initialized and _steam_ref != null:
		if _steam_ref.has_method("setAchievement"):
			_steam_ref.setAchievement(api_name)
			store_stats()
			achievement_unlocked.emit(api_name)
			print("[SteamWorks Express] Achievement unlocked: ", api_name)
			return true
	
	# Mock mode fallback
	_mock_achievements[api_name] = true
	achievement_unlocked.emit(api_name)
	print("[SteamWorks Express MOCK] Achievement unlocked: ", api_name)
	return true

## Clears/resets an achievement by API name.
func clear_achievement(api_name: String) -> bool:
	if is_steam_initialized and _steam_ref != null:
		if _steam_ref.has_method("clearAchievement"):
			_steam_ref.clearAchievement(api_name)
			store_stats()
			print("[SteamWorks Express] Achievement cleared: ", api_name)
			return true

	_mock_achievements[api_name] = false
	print("[SteamWorks Express MOCK] Achievement cleared: ", api_name)
	return true

## Checks if an achievement is unlocked.
func is_achievement_unlocked(api_name: String) -> bool:
	if is_steam_initialized and _steam_ref != null:
		if _steam_ref.has_method("getAchievement"):
			var res = _steam_ref.getAchievement(api_name)
			if typeof(res) == TYPE_DICTIONARY:
				return res.get("achieved", false)
			elif typeof(res) == TYPE_BOOL:
				return res

	return _mock_achievements.get(api_name, false)

## Sets an integer statistic value.
func set_stat_int(api_name: String, value: int) -> bool:
	if is_steam_initialized and _steam_ref != null:
		if _steam_ref.has_method("setStatInt"):
			_steam_ref.setStatInt(api_name, value)
			store_stats()
			stat_updated.emit(api_name, value)
			print("[SteamWorks Express] Stat set: %s = %d" % [api_name, value])
			return true

	_mock_stats[api_name] = value
	stat_updated.emit(api_name, value)
	print("[SteamWorks Express MOCK] Stat set: %s = %d" % [api_name, value])
	return true

## Retrieves an integer statistic value.
func get_stat_int(api_name: String) -> int:
	if is_steam_initialized and _steam_ref != null:
		if _steam_ref.has_method("getStatInt"):
			var val = _steam_ref.getStatInt(api_name)
			if typeof(val) == TYPE_INT:
				return val
			elif typeof(val) == TYPE_DICTIONARY:
				return val.get("value", 0)

	return _mock_stats.get(api_name, 0)

## Flushes stats and achievements to Steam servers.
func store_stats() -> bool:
	if is_steam_initialized and _steam_ref != null:
		if _steam_ref.has_method("storeStats"):
			return _steam_ref.storeStats()
	return true

# ==============================================================================
# 3. CLOUD SAVE (STEAM REMOTE STORAGE)
# ==============================================================================

## Saves text content to Steam Cloud.
func save_cloud_file(file_name: String, content: String) -> bool:
	if is_steam_initialized and _steam_ref != null:
		if _steam_ref.has_method("fileWrite"):
			var buffer = content.to_utf8_buffer()
			var res = _steam_ref.fileWrite(file_name, buffer, buffer.size())
			var success: bool = false
			if typeof(res) == TYPE_BOOL:
				success = res
			elif typeof(res) == TYPE_DICTIONARY:
				success = res.get("ret", false) or res.get("success", false) or res.get("result", false)
			elif typeof(res) == TYPE_INT:
				success = (res == 1)

			cloud_save_completed.emit(file_name, success)
			print("[SteamWorks Express] Cloud save '%s': %s" % [file_name, "SUCCESS" if success else "FAILED"])
			return success

	_mock_cloud_files[file_name] = content
	cloud_save_completed.emit(file_name, true)
	print("[SteamWorks Express MOCK] Cloud save file written: ", file_name)
	return true

## Reads text content from Steam Cloud.
func load_cloud_file(file_name: String) -> String:
	if is_steam_initialized and _steam_ref != null:
		if _steam_ref.has_method("fileRead") and cloud_file_exists(file_name):
			var file_size: int = 0
			if _steam_ref.has_method("getFileSize"):
				file_size = _steam_ref.getFileSize(file_name)
			if file_size <= 0:
				return ""
			var data = _steam_ref.fileRead(file_name, file_size)
			
			if typeof(data) == TYPE_DICTIONARY:
				if data.has("buf"):
					var buf = data.get("buf")
					if typeof(buf) == TYPE_PACKED_BYTE_ARRAY:
						return buf.get_string_from_utf8()
					elif typeof(buf) == TYPE_STRING:
						return buf
				elif data.has("content"):
					return str(data.get("content"))
			elif typeof(data) == TYPE_PACKED_BYTE_ARRAY:
				return data.get_string_from_utf8()
			elif typeof(data) == TYPE_STRING:
				return data

	return _mock_cloud_files.get(file_name, "")

## Deletes a file from Steam Cloud.
func delete_cloud_file(file_name: String) -> bool:
	if is_steam_initialized and _steam_ref != null:
		if _steam_ref.has_method("fileDelete"):
			return _steam_ref.fileDelete(file_name)

	return _mock_cloud_files.erase(file_name)

## Checks whether a file exists in Steam Cloud.
func cloud_file_exists(file_name: String) -> bool:
	if is_steam_initialized and _steam_ref != null:
		if _steam_ref.has_method("fileExists"):
			return _steam_ref.fileExists(file_name)

	return _mock_cloud_files.has(file_name)

# ==============================================================================
# 4. RICH PRESENCE & OVERLAY
# ==============================================================================

## Sets a key-value pair for Steam Rich Presence.
func set_rich_presence(key: String, value: String) -> bool:
	if is_steam_initialized and _steam_ref != null:
		if _steam_ref.has_method("setRichPresence"):
			return _steam_ref.setRichPresence(key, value)

	print("[SteamWorks Express MOCK] Rich Presence set [%s]: %s" % [key, value])
	return true

## Convenience method to set the player status in Steam friends list.
func set_status_presence(status_text: String) -> void:
	set_rich_presence("status", status_text)
	set_rich_presence("steam_display", "#StatusWithoutStringParam")

## Clears all Rich Presence key-value pairs.
func clear_rich_presence() -> void:
	if is_steam_initialized and _steam_ref != null:
		if _steam_ref.has_method("clearRichPresence"):
			_steam_ref.clearRichPresence()

## Opens a standard Steam overlay dialog ("Friends", "Achievements", "Community").
func open_overlay(dialog: String = "Friends") -> void:
	if is_steam_initialized and _steam_ref != null:
		if _steam_ref.has_method("activateGameOverlay"):
			_steam_ref.activateGameOverlay(dialog)
			return
	print("[SteamWorks Express MOCK] Opening Overlay Dialog: ", dialog)

## Opens a web page in the built-in Steam overlay.
func open_overlay_url(url: String) -> void:
	if is_steam_initialized and _steam_ref != null:
		if _steam_ref.has_method("activateGameOverlayToWebPage"):
			_steam_ref.activateGameOverlayToWebPage(url)
			return
	OS.shell_open(url)

# ==============================================================================
# 5. USER INFORMATION HELPER METHODS
# ==============================================================================

func get_steam_id() -> int:
	return steam_id

func get_persona_name() -> String:
	return persona_name
