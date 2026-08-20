# ⚡ SteamWorks Express (Community Edition v1.0.1)

[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Godot 4.x Compatible](https://img.shields.io/badge/Godot-4.4%20%7C%204.5%20%7C%204.6%20%7C%204.7%2B-478cbf.svg)](https://godotengine.org/releases/)
[![Itch.io](https://img.shields.io/badge/Itch.io-Download%20Free-fa5c5c.svg)](https://ehplodor.itch.io/steamworks-express-for-godot-4)
[![GitHub Repo](https://img.shields.io/badge/GitHub-Community%20Repo-181717.svg)](https://github.com/Ehplodor/steamworks-express-community)

> **Ultra-lightweight, zero-config GDScript wrapper for Steamworks in Godot 4 (Tested on Godot 4.4, 4.5, 4.6, 4.7+).**  
> Add Steam Achievements, Stats, Cloud Save, and Rich Presence to your Godot 4 game in under 60 seconds — 100% Free and Open-Source.  
> 
> 🎮 **Download Free on Itch.io**: [ehplodor.itch.io/steamworks-express-for-godot-4](https://ehplodor.itch.io/steamworks-express-for-godot-4)  
> 🛠️ **Developer Integration Guide**: [`advice2dev.md`](file:///c:/Dev/SteamWorks%20Express%20for%20Godot%204/advice2dev.md)  
> 🤖 **AI Agents Protocol**: [`AGENTS.md`](file:///c:/Dev/SteamWorks%20Express%20for%20Godot%204/AGENTS.md)  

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
| `signal overlay_toggled(active: bool)` | Emitted when Steam in-game overlay is opened or closed. |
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

## 🚀 What's New in v1.0.1

- ⚡ **Zero Reflection Overhead**: Cached callback detection eliminates `has_method` reflection checks every frame in `_process`.
- 🛡️ **Lifecycle Auto-Flush**: Automatic `store_stats()` synchronization upon game exit (`NOTIFICATION_WM_CLOSE_REQUEST` and `NOTIFICATION_PREDELETE`).
- 📡 **Multi-Signature Signal Safety**: Multi-version GodotSteam callback compatibility for overlay and stats received signals.
- ☁️ **Hardened Cloud Storage**: Graceful handling of empty or missing cloud files and robust file existence/deletion methods.
- 🎨 **Enhanced Dark UI Demo Scene**: Modern dark theme styling with rounded cards, dynamic status pill badge, and complete interactive controls for all APIs.

---

## 🛠️ Testing with AppID 480 (Spacewar)

1. Ensure Steam desktop app is running on your machine.
2. Keep `steam_appid.txt` containing `480` in your root project folder.
3. Run `res://scenes/demo_scene.tscn` to test all interactive features live!

---

## 📦 Download & Support

SteamWorks Express (Community Edition) is **100% free and open-source** under the MIT License.

- 🎮 **Itch.io Page**: [https://ehplodor.itch.io/steamworks-express-for-godot-4](https://ehplodor.itch.io/steamworks-express-for-godot-4)  
  *(You can download the ready-to-use zip archive for free, or support development with a voluntary contribution!)*
- 🌟 **GitHub Repository**: [https://github.com/Ehplodor/steamworks-express-community](https://github.com/Ehplodor/steamworks-express-community)
- ⭐ Don't forget to **Star the repo** on GitHub if you find it helpful!

---

## 🚀 Upcoming: SteamWorks Express PRO

Looking for advanced Steam features? The **PRO Edition** is in active development and will include:
- 🌐 **P2P Multiplayer & Steam Sockets**: Low-latency peer-to-peer networking without dedicated servers.
- 👥 **Steam Lobbies & Matchmaking**: Lobby creation, browser, filters, and friend invites via Steam Overlay.
- 🎙️ **Steam Voice Chat**: Built-in compressed spatialized voice communication.
- 🎨 **Plug & Play UI Components**: Drop-in leaderboard displays, achievement popups, and invite buttons.

---

## 🛠️ Need Custom 48h Steam Integration?

Need help setting up your Steamworks Partner dashboard, achievements, leaderboard pipelines, and cloud save directly inside your game codebase?

> 📧 **Custom 48h Steam Integration Service**  
> Fast, turnkey integration into your Godot 4 project with zero hassle.  
> Contact via Itch.io page or GitHub discussions!
