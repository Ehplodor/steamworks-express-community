# 📜 SteamWorks Express for Godot 4 - Version History & Accomplishments

All major release notes, summaries of accomplishments, features, and architectural updates across versions are documented here.

---

## 🟢 [v1.0.0] - 2026-08-18 (Initial Public Release)

### 🎯 Overview & Objectives Achieved
- **Product**: SteamWorks Express for Godot 4 (Ultra-lightweight GDScript Steamworks wrapper & starter kit).
- **Architecture**: Standalone GDScript 2.0 implementation (< 500 LOC total across core scripts).
- **Target Compatibility**: Godot 4.x (Tested & optimized for modern releases including Godot 4.4, 4.5, 4.6, 4.7+ across Forward+, Mobile, and Compatibility renderers).

### 🛠️ Key Technical Accomplishments
1. **Autoload Singleton (`SteamManager.gd` - v1.0.0)**
   - **Transparent Init & Callbacks**: Auto-detects GodotSteam bindings (`Steam` singleton/class/meta) and runs `Steam.run_callbacks()` in `_process()`.
   - **Fail-Safe Mock Mode**: Automatically falls back to safe mock/simulated mode when Steam desktop client is closed or GodotSteam is absent, preventing crashes in the editor or dev builds.
   - **Simplified Achievements API**: Unlocking (`unlock_achievement`), resetting (`clear_achievement`), checking state (`is_achievement_unlocked`).
   - **Simplified Statistics API**: Setting int stats (`set_stat_int`), reading int stats (`get_stat_int`), flushing to server (`store_stats`).
   - **Cloud Save (Remote Storage)**: Isolated file operations (`save_cloud_file`, `load_cloud_file`, `cloud_file_exists`, `delete_cloud_file`). Automatic `Dictionary` buffer extraction (`data.buf`) for GodotSteam 4.x compatibility.
   - **Rich Presence & Overlay**: 1-line status updates (`set_status_presence`, `set_rich_presence`), overlay triggers (`open_overlay`, `open_overlay_url`).
   - **Event Signals**: `steam_initialized`, `achievement_unlocked`, `stat_updated`, `cloud_save_completed`, `overlay_toggled`.

2. **Interactive Visual Tester (`DemoScene.tscn` / `DemoScene.gd` - v1.0.0)**
   - Header bar displaying live connection state (`ONLINE`, `MOCK MODE`), AppID `480` (Spacewar test ID), player persona name, and Steam ID.
   - Interactive testing panels for Achievements, Stats, Cloud Storage, and Rich Presence.
   - Real-time timestamped event log console displaying signals and API activity.
   - **Defensive Null Guards**: Added safe instance checks (`if sm != null`) across all UI button press handlers in `demo_scene.gd` to guarantee bulletproof execution without runtime null reference errors.

3. **Godot 4 Addon Packaging & Configuration (v1.0.0)**
   - `addons/steamworks_express/plugin.cfg`: Plugin metadata configured.
   - `addons/steamworks_express/steamworks_express_plugin.gd`: Automatic registration of `SteamManager` Autoload upon enabling the plugin.
   - `project.godot`: Pre-configured Autoload and main scene setting.
   - `steam_appid.txt`: AppID `480` included for instant out-of-the-box local testing.

4. **Documentation & Starter Kit (v1.0.0)**
   - `README.md`: Complete "Integration in 60 seconds" guide, full API reference matrix, mock mode guide, and commercial launch playbook (€12.99 base price, €9.99 early bird, €150 custom integration upsell).
   - `LICENSE`: MIT License.
