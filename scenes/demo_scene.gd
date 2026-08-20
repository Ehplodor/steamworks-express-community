# ==============================================================================
# SteamWorks Express - Interactive Demo Scene Controller
# File: res://scenes/demo_scene.gd
# Version: 1.0.1
# Description: Visual UI tester for Achievements, Stats, Cloud Save, Rich Presence, and Overlay.
# ==============================================================================
extends Control

@onready var status_badge: Label = $MarginContainer/VBoxContainer/HeaderPanel/HBox/StatusBadge
@onready var user_info_label: Label = $MarginContainer/VBoxContainer/HeaderPanel/HBox/UserInfoLabel
@onready var ach_status_label: Label = $MarginContainer/VBoxContainer/MainBody/LeftColumn/AchPanel/VBox/AchStatusLabel
@onready var stats_display_label: Label = $MarginContainer/VBoxContainer/MainBody/LeftColumn/StatsPanel/VBox/StatsLabel
@onready var cloud_text_input: LineEdit = $MarginContainer/VBoxContainer/MainBody/LeftColumn/CloudPanel/VBox/CloudInput
@onready var custom_presence_input: LineEdit = $MarginContainer/VBoxContainer/MainBody/LeftColumn/PresencePanel/VBox/HBoxCustom/CustomPresenceInput
@onready var console_output: TextEdit = $MarginContainer/VBoxContainer/MainBody/RightColumn/ConsolePanel/VBox/ConsoleOutput

var kills_count: int = 0
var score_count: int = 0

func _ready() -> void:
	_log("⚡ Initializing SteamWorks Express v1.0.1 Demo Scene...")
	
	# Connect signals from SteamManager if available
	var sm = _get_steam_manager()
	if sm != null:
		sm.steam_initialized.connect(_on_steam_initialized)
		sm.achievement_unlocked.connect(_on_achievement_unlocked)
		sm.stat_updated.connect(_on_stat_updated)
		sm.cloud_save_completed.connect(_on_cloud_save_completed)
		sm.overlay_toggled.connect(_on_overlay_toggled)
		
		# Initial state update
		_update_ui_state(sm.is_steam_initialized, sm.is_mock_mode, sm.persona_name, sm.steam_id)
		_refresh_achievements_ui()
		_refresh_stats_ui()
	else:
		_log("⚠️ [WARNING] SteamManager autoload not detected at /root/SteamManager.")
		status_badge.text = "OFFLINE"
		status_badge.add_theme_color_override("font_color", Color(1.0, 0.4, 0.4))

# --- UI HANDLERS ---

func _update_ui_state(initialized: bool, mock: bool, persona: String, id_val: int) -> void:
	if initialized:
		status_badge.text = "ONLINE (AppID: 480)"
		status_badge.add_theme_color_override("font_color", Color(0.3, 0.9, 0.5))
		user_info_label.text = "Player: %s | ID: %d" % [persona, id_val]
		_log(" Connected to Steam API as %s (SteamID: %d)" % [persona, id_val])
	else:
		status_badge.text = "MOCK MODE (Offline)" if mock else "DISCONNECTED"
		status_badge.add_theme_color_override("font_color", Color(1.0, 0.7, 0.2))
		user_info_label.text = "Player: %s (Simulated)" % persona
		_log("ℹ️ Running in Mock Mode. Steam functions are simulated.")

func _refresh_achievements_ui() -> void:
	var sm = _get_steam_manager()
	if sm != null and ach_status_label != null:
		var win_unlocked = sm.is_achievement_unlocked("ACH_WIN_ONE_GAME")
		var travel_unlocked = sm.is_achievement_unlocked("ACH_TRAVEL_FAR_ACCUM")
		ach_status_label.text = "Win Ach: %s  |  Travel Ach: %s" % [
			"✅ Unlocked" if win_unlocked else "🔒 Locked",
			"✅ Unlocked" if travel_unlocked else "🔒 Locked"
		]

func _refresh_stats_ui() -> void:
	var sm = _get_steam_manager()
	if sm != null and stats_display_label != null:
		kills_count = sm.get_stat_int("stat_kills")
		score_count = sm.get_stat_int("stat_score")
		stats_display_label.text = "Kills: %d  |  Score: %d" % [kills_count, score_count]

# --- ACHIEVEMENTS ---

func _on_unlock_win_btn_pressed() -> void:
	var sm = _get_steam_manager()
	if sm != null:
		sm.unlock_achievement("ACH_WIN_ONE_GAME")
		_refresh_achievements_ui()

func _on_unlock_travel_btn_pressed() -> void:
	var sm = _get_steam_manager()
	if sm != null:
		sm.unlock_achievement("ACH_TRAVEL_FAR_ACCUM")
		_refresh_achievements_ui()

func _on_reset_achievements_btn_pressed() -> void:
	var sm = _get_steam_manager()
	if sm != null:
		sm.clear_achievement("ACH_WIN_ONE_GAME")
		sm.clear_achievement("ACH_TRAVEL_FAR_ACCUM")
		_refresh_achievements_ui()
	_log("🏆 Cleared demo achievements (ACH_WIN_ONE_GAME, ACH_TRAVEL_FAR_ACCUM).")

# --- STATS ---

func _on_add_kill_btn_pressed() -> void:
	kills_count += 1
	var sm = _get_steam_manager()
	if sm != null: sm.set_stat_int("stat_kills", kills_count)

func _on_add_score_btn_pressed() -> void:
	score_count += 500
	var sm = _get_steam_manager()
	if sm != null: sm.set_stat_int("stat_score", score_count)

func _on_refresh_stats_btn_pressed() -> void:
	_refresh_stats_ui()
	_log("📊 Fetched latest stats from SteamManager -> Kills: %d, Score: %d" % [kills_count, score_count])

# --- CLOUD SAVE ---

func _on_save_cloud_btn_pressed() -> void:
	var payload = cloud_text_input.text
	if payload.is_empty():
		payload = '{"level": 5, "gold": 1250, "checkpoint": "Dungeon_03"}'
		cloud_text_input.text = payload
	
	var sm = _get_steam_manager()
	if sm != null: sm.save_cloud_file("user_save.json", payload)

func _on_load_cloud_btn_pressed() -> void:
	var sm = _get_steam_manager()
	if sm != null:
		var data = sm.load_cloud_file("user_save.json")
		if data.is_empty():
			_log("☁️ Cloud save file 'user_save.json' not found or empty.")
		else:
			cloud_text_input.text = data
			_log("☁️ Loaded Cloud Save Data: " + data)

func _on_check_cloud_exists_btn_pressed() -> void:
	var sm = _get_steam_manager()
	if sm != null:
		var exists = sm.cloud_file_exists("user_save.json")
		_log("☁️ Cloud file 'user_save.json' exists: " + ("YES (Found)" if exists else "NO (Not Found)"))

func _on_delete_cloud_btn_pressed() -> void:
	var sm = _get_steam_manager()
	if sm != null:
		var res = sm.delete_cloud_file("user_save.json")
		_log("☁️ Deleted 'user_save.json' from Steam Cloud: " + ("SUCCESS" if res else "NOT FOUND"))

# --- RICH PRESENCE ---

func _on_presence_menu_pressed() -> void:
	var sm = _get_steam_manager()
	if sm != null: sm.set_status_presence("In Main Menu")
	_log("💬 Rich Presence updated: 'In Main Menu'")

func _on_presence_dungeon_pressed() -> void:
	var sm = _get_steam_manager()
	if sm != null: sm.set_status_presence("Exploring Level 4 - Dark Cave")
	_log("💬 Rich Presence updated: 'Exploring Level 4 - Dark Cave'")

func _on_presence_boss_pressed() -> void:
	var sm = _get_steam_manager()
	if sm != null: sm.set_status_presence("Fighting Final Boss! (Health: 100%)")
	_log("💬 Rich Presence updated: 'Fighting Final Boss!'")

func _on_set_custom_presence_pressed() -> void:
	var custom_text = custom_presence_input.text.strip_edges()
	if custom_text.is_empty():
		custom_text = "Custom Adventure in Progress"
		custom_presence_input.text = custom_text
	var sm = _get_steam_manager()
	if sm != null: sm.set_status_presence(custom_text)
	_log("💬 Rich Presence updated: '%s'" % custom_text)

# --- OVERLAY ---

func _on_open_friends_pressed() -> void:
	var sm = _get_steam_manager()
	if sm != null: sm.open_overlay("Friends")
	_log("🎮 Requested Steam Overlay: Friends")

func _on_open_achievements_pressed() -> void:
	var sm = _get_steam_manager()
	if sm != null: sm.open_overlay("Achievements")
	_log("🎮 Requested Steam Overlay: Achievements")

func _on_open_store_pressed() -> void:
	var sm = _get_steam_manager()
	if sm != null: sm.open_overlay_url("https://store.steampowered.com/app/480")
	_log("🎮 Requested Steam Overlay URL: Spacewar Store Page")

# --- CONSOLE UTILITIES ---

func _on_clear_console_pressed() -> void:
	console_output.text = ""
	_log("📜 Console logs cleared.")

func _on_copy_console_pressed() -> void:
	DisplayServer.clipboard_set(console_output.text)
	_log("📋 Console logs copied to clipboard.")

# --- SIGNAL CALLBACKS ---

func _on_steam_initialized(success: bool, persona: String) -> void:
	var sm = _get_steam_manager()
	if sm != null:
		_update_ui_state(success, sm.is_mock_mode, persona, sm.steam_id)
		_refresh_achievements_ui()
		_refresh_stats_ui()

func _on_achievement_unlocked(ach_name: String) -> void:
	_log("🏆 Signal Received: Achievement Unlocked -> " + ach_name)
	_refresh_achievements_ui()

func _on_stat_updated(stat_name: String, new_val: int) -> void:
	_log("📊 Signal Received: Stat Updated -> %s = %d" % [stat_name, new_val])
	_refresh_stats_ui()

func _on_cloud_save_completed(file_name: String, success: bool) -> void:
	_log("☁️ Signal Received: Cloud Save '%s' -> %s" % [file_name, "SUCCESS" if success else "FAILED"])

func _on_overlay_toggled(active: bool) -> void:
	_log("🎮 Signal Received: Overlay Toggled -> " + ("OPEN" if active else "CLOSED"))

# --- HELPERS ---

func _get_steam_manager() -> Node:
	if has_node("/root/SteamManager"):
		return get_node("/root/SteamManager")
	return null

func _log(message: String) -> void:
	if console_output == null:
		print(message)
		return
	var timestamp = Time.get_time_string_from_system()
	console_output.text += "[%s] %s\n" % [timestamp, message]
	console_output.scroll_vertical = console_output.get_line_count()
