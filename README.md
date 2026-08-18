# ⚡ SteamWorks Express for Godot 4 (v1.0.0)

> **Ultra-lightweight, zero-config GDScript wrapper for Steamworks in Godot 4.**  
> Add Steam Achievements, Stats, Cloud Save, and Rich Presence to your Godot 4 game in under 60 seconds — without complex C++ compilation or messy boilerplates.  
> 📜 **Version History**: See [`history.md`](file:///c:/Dev/SteamWorks%20Express%20for%20Godot%204/history.md)  
> 🛠️ **Developer Integration Guide**: See [`advice2dev.md`](file:///c:/Dev/SteamWorks%20Express%20for%20Godot%204/advice2dev.md)  
> 🤖 **AI Agents Protocol**: See [`AGENTS.md`](file:///c:/Dev/SteamWorks%20Express%20for%20Godot%204/AGENTS.md)

---

## 🚀 Integration in 60 Seconds

### Step 1: Copy to your Project
Copy the `addons/steamworks_express` folder into your Godot project's `res://addons/` directory.

### Step 2: Enable Autoload
1. Open **Project Settings** → **Plugins**.
2. Enable **SteamWorks Express**.
3. *Done!* The `SteamManager` singleton is automatically registered at `/root/SteamManager`.

---

## ⚡ Quickstart Code Example

```gdscript
extends Node2D

func _ready() -> void:
	# 1. Connect to Steam initialization signal
	SteamManager.steam_initialized.connect(_on_steam_ready)
	
	# 2. Set Rich Presence status in 1 line
	SteamManager.set_status_presence("In Level 3 - Boss Battle")

func _on_steam_ready(success: bool, persona_name: String) -> void:
	print("Hello ", persona_name, "! Steam Connected: ", success)

func _on_player_won_game() -> void:
	# 3. Unlock Achievement
	SteamManager.unlock_achievement("ACH_WIN_ONE_GAME")
	
	# 4. Update Stat & Save to Cloud
	SteamManager.set_stat_int("stat_kills", 42)
	SteamManager.save_cloud_file("user_save.json", '{"level": 3, "gold": 500}')
```

---

## 📚 API Reference

### 1. Initialization & Signals
| Method / Signal | Description |
| :--- | :--- |
| `initialize_steam(app_id: int = -1) -> bool` | Re-initializes Steam API with optional custom AppID. |
| `signal steam_initialized(success, persona_name)` | Emitted when Steam API connection is established or fails. |
| `get_steam_id() -> int` | Returns 64-bit Steam ID. |
| `get_persona_name() -> String` | Returns player's Steam profile name. |

### 2. Achievements
| Method | Return | Description |
| :--- | :--- | :--- |
| `unlock_achievement(name: String)` | `bool` | Unlocks specified achievement and flushes stats to Steam. |
| `clear_achievement(name: String)` | `bool` | Resets specified achievement. |
| `is_achievement_unlocked(name: String)` | `bool` | Returns `true` if achievement is unlocked. |

### 3. Statistics
| Method | Return | Description |
| :--- | :--- | :--- |
| `set_stat_int(name: String, value: int)` | `bool` | Sets integer stat and flushes to Steam servers. |
| `get_stat_int(name: String)` | `int` | Returns current value of integer stat. |
| `store_stats()` | `bool` | Flushes dirty stats & achievements to Steam. |

### 4. Cloud Save (Remote Storage)
| Method | Return | Description |
| :--- | :--- | :--- |
| `save_cloud_file(file_name, content)` | `bool` | Writes string or JSON data to Steam Remote Storage. |
| `load_cloud_file(file_name)` | `String` | Reads file content from Steam Cloud. |
| `cloud_file_exists(file_name)` | `bool` | Checks if remote file exists. |
| `delete_cloud_file(file_name)` | `bool` | Deletes file from Steam Cloud. |

### 5. Rich Presence & Overlay
| Method | Description |
| :--- | :--- |
| `set_status_presence(status_text)` | Updates player status shown in Steam friends list. |
| `set_rich_presence(key, value)` | Sets custom key-value pairs for Steam Rich Presence. |
| `clear_rich_presence()` | Clears all active Rich Presence keys. |
| `open_overlay(dialog: String = "Friends")` | Opens overlay dialog (`"Friends"`, `"Achievements"`, `"Community"`). |
| `open_overlay_url(url: String)` | Opens web URL inside Steam in-game browser. |

---

## 🛡️ Fail-Safe Mock / Offline Mode

When running in the Godot Editor without GodotSteam binaries loaded or with Steam closed:
- `SteamManager` **will not crash your game**.
- Automatically switches to **Mock / Offline Mode**.
- Simulates unlocking achievements, setting stats, saving cloud files, and logging event warnings cleanly.

---

## 🛠️ Testing with AppID 480 (Spacewar)

1. Ensure Steam desktop app is running on your machine.
2. Keep `steam_appid.txt` containing `480` in your root project folder.
3. Run `res://scenes/demo_scene.tscn` to test all interactive features live!

---

## 💼 Launch & Sales Strategy (1 000 € Goal / 30 Days)

### Pricing & Distribution Model
- **Regular Price**: ~12.99 € ($14.99 USD)
- **Early Bird Offer**: 9.99 € for the first 30 purchases on Itch.io & Gumroad.
- **Direct Payout**: Instant cashflow via Stripe/PayPal (avoiding store 60-day payout delays).

### Upselling Services
Add an optional tier or callout on your store page:
> 🛠️ **Custom 48h Steam Integration Service** (€150)  
> *Need help setting up your Steamworks dashboard, achievements, and cloud save directly in your game codebase? We'll integrate it for you in 48 hours.*  
> *(3-4 requests double your income!)*

### Marketing Channels
- **r/godot**: Post a 45-second demo GIF showing "Add Steam Achievements to Godot 4 in 2 Minutes".
- **Godot Official Discord**: Showcase in `#showcase` / `#tools`.
- **Twitter/X**: `#godotengine` `#indiedev` `#gamedev`.
