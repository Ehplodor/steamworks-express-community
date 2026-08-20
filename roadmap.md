# 🗺️ SteamWorks Express (Community Edition) — Public Roadmap

Welcome to the public roadmap for **SteamWorks Express (Community Edition)**! This document tracks released milestones, features currently in development, and future community enhancements for Godot 4.

---

## 🌟 Releases & Milestones

```
[v1.0.0 ✅ Stable] ────▶ [v1.1.0 ⏳ Leaderboards] ────▶ [v1.2.0 🔮 Steam Input] ────▶ [v1.3.0 📦 Workshop]
```

---

### ✅ Version 1.0.0 (Current Stable Release)

*Initial open-source release providing a zero-crash, 1-line GDScript wrapper around Steamworks.*

- [x] **Autoload Singleton (`SteamManager`)** : Global 1-line API accessible anywhere in GDScript.
- [x] **Fail-Safe Mock / Offline Mode** : Prevents game crashes if Steam is offline or GodotSteam binaries are missing during local development.
- [x] **Achievements Management** : `unlock_achievement()`, `clear_achievement()`, `is_achievement_unlocked()`.
- [x] **Player Statistics** : `set_stat_int()`, `get_stat_int()`, `store_stats()`.
- [x] **Steam Cloud Save (Remote Storage)** : `save_cloud_file()`, `load_cloud_file()`, `cloud_file_exists()`, `delete_cloud_file()`.
- [x] **Rich Presence & Steam Overlay** : `set_status_presence()`, `set_rich_presence()`, `open_overlay()`, `open_overlay_url()`.
- [x] **AI Agents Protocol (`AGENTS.md`)** : Standardized coding protocol for Cursor, Antigravity, Gemini, and Claude.
- [x] **Interactive Demo Scene** : `res://scenes/demo_scene.tscn` with real-time signal logging console.

---

### ⏳ Version 1.1.0 (In Development)

*Goal: Add seamless global leaderboards and online scoreboards.*

- [ ] **Steam Leaderboards API** :
  - `SteamManager.upload_score(leaderboard_name, score)` : Upload high scores with keep-best or force-update policies.
  - `SteamManager.get_top_scores(leaderboard_name, count)` : Retrieve global top rankings.
  - `SteamManager.get_friend_scores(leaderboard_name)` : Filter rankings to show only friends.
- [ ] **Signal Callbacks for Leaderboards** : `leaderboard_score_uploaded`, `leaderboard_scores_received`.
- [ ] **Continuous Modern Godot 4.x Compatibility (4.4, 4.5, 4.6, 4.7+)** : Active validation across the latest engine enhancements (HDR rendering, revamped audio bus, Jolt Physics, new editor themes) and latest GodotSteam GDExtensions.

---

### 🔮 Version 1.2.0 (Planned)

*Goal: Enhanced controller support and player profile utilities.*

- [ ] **Steam Input & Controller Glyphs** :
  - Automatic detection of connected gamepad type (Xbox, PlayStation DualSense, Nintendo Switch Pro, Steam Deck).
  - Helper functions to load controller button glyphs directly into Godot UI.
- [ ] **Steam Friends Helpers** :
  - `SteamManager.get_friends_list()` : Retrieve Steam friends list with online/in-game status.

---

### 📦 Version 1.3.0 (Future Outlook)

*Goal: User-Generated Content (UGC) and community creations.*

- [ ] **Steam Workshop Basic Integration** :
  - `SteamManager.query_workshop_items()` : Search and list community mods/maps.
  - `SteamManager.download_workshop_item(item_id)` : Direct download to game user directory.

---

## 💡 Suggest a Feature or Report a Bug

We welcome community feedback! If you have ideas for new features or encounter any issues:
- Open a discussion or report an issue on the [GitHub Repository Issues](https://github.com/Ehplodor/steamworks-express-community/issues).
- Download the latest builds directly on [Itch.io](https://ehplodor.itch.io/steamworks-express-for-godot-4).
