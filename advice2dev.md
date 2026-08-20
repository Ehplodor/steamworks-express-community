# 🛠️ Guide d'Intégration Concrète & Manuel Développeur (Advice2Dev)

> **SteamWorks Express for Godot 4 (v1.0.1)**  
> Ce manuel fournit un guide pas-à-pas exhaustif pour intégrer, configurer, tester et publier un jeu Godot 4 avec Steamworks.

---

## 📑 Table des Matières

1. [Architecture & Installation Rapide](#1-architecture--installation-rapide)
2. [Configuration du Portail Steamworks Partner](#2-configuration-du-portail-steamworks-partner)
3. [Exemples de Code Concrets (Copier-Coller)](#3-exemples-de-code-concrets-copier-coller)
4. [Référence Complète de l'API & Signaux](#4-référence-complète-de-lapi--signaux)
5. [Exportation & Déploiement (Windows, Mac, Linux, Steam Deck)](#5-exportation--déploiement-windows-mac-linux-steam-deck)
6. [Guide de Dépannage & FAQ Développeur](#6-guide-de-dépannage--faq-développeur)
7. [Intégration Automatisée par Assistant IA (AGENTS.md)](#7-intégration-automatisée-par-assistant-ia-agentsmd)

---

## ⚡ 1. Architecture & Installation Rapide

### 1.1 Structure des Fichiers
```
votre_projet_godot/
├── addons/
│   └── steamworks_express/
│       ├── plugin.cfg
│       ├── steamworks_express_plugin.gd
│       └── steam_manager.gd          <-- Singleton Autoload
├── res://scenes/
├── steam_appid.txt                   <-- Requis pour les tests locaux (ex: 480)
```

### 1.2 Procédure d'installation (3 minutes)

1. **Copier le dossier Addon** :  
   Copiez `addons/steamworks_express` dans le dossier `res://addons/` de votre projet.

2. **Activer le Plugin** :  
   Dans Godot 4 : **Projet** ➔ **Paramètres du projet** ➔ Onglet **Plugins** ➔ Cochez **Activer** à côté de `SteamWorks Express`.  
   *Résultat* : Le singleton `SteamManager` est immédiatement disponible de manière globale dans tout votre code GDScript.

3. **Ajouter l'extension GodotSteam (Production)** :  
   - Ouvrez l'onglet **AssetLib** dans Godot 4.
   - Cherchez **GodotSteam GDExtension** et installez-le.
   - *Note de sécurité* : Si GodotSteam n'est pas installé lors du développement local ou si Steam est fermé, `SteamManager` bascule automatiquement en **Mode Mock (Offline)** sans planter.

---

## 🛠️ 2. Configuration du Portail Steamworks Partner

Avant que les succès, statistiques et sauvegardes Cloud ne fonctionnent en production, vous devez les déclarer sur la plateforme [Steamworks Partner](https://partner.steamgames.com).

### 2.1 Déclaration des Succès (Achievements)
1. Allez dans **Admin App** ➔ **Statistiques & Succès** ➔ **Succès**.
2. Créez votre succès :
   - **ID de l'API** (ex: `ACH_KILL_FINAL_BOSS`) : *Doit correspondre exactement au nom passé dans GDScript.*
   - **Nom d'affichage** (ex: *Tueur de Dragon*)
   - **Description** (ex: *Vaincre le boss du niveau 5*)
   - **Icônes** : Importez les images 64x64px (Débloqué et Verrouillé).
3. Cliquez sur **Enregistrer** puis **Publier les modifications**.

### 2.2 Déclaration des Statistiques (Stats)
1. Allez dans **Admin App** ➔ **Statistiques & Succès** ➔ **Statistiques**.
2. Ajoutez une statistique :
   - **ID de l'API** (ex: `stat_total_kills`)
   - **Type** : `INT` (Entier)
   - **Nom d'affichage** : Ennemis tués
3. Publiez les modifications.

### 2.3 Configuration du Steam Cloud (Remote Storage)
1. Allez dans **Configuration App** ➔ **Steam Cloud**.
2. Définissez le quota par utilisateur (ex: `100 MB` et `1000 fichiers`).
3. (Optionnel) Définissez des règles d'auto-cloud si vous souhaitez que Steam gère les sauvegardes de manière transparente, ou utilisez `SteamManager.save_cloud_file()` pour un contrôle précis en code.

---

## 💻 3. Exemples de Code Concrets (Copier-Coller)

### 3.1 Débloquer un Succès & Mettre à Jour les Stats
```gdscript
extends Node

# Lors de la victoire du joueur
func on_boss_defeated() -> void:
	# 1. Débloquer le succès Steam
	SteamManager.unlock_achievement("ACH_KILL_FINAL_BOSS")
	
	# 2. Incrémenter la statistique du nombre de victoires
	var current_wins: int = SteamManager.get_stat_int("stat_boss_wins")
	SteamManager.set_stat_int("stat_boss_wins", current_wins + 1)
```

### 3.2 Système Complet de Sauvegarde / Chargement Cloud (JSON)
```gdscript
extends Node

const SAVE_PATH: String = "user_profile.json"

## Sauvegarder la progression
func save_player_data(coins: int, level: int, inventory: Array) -> bool:
	var save_dict: Dictionary = {
		"coins": coins,
		"level": level,
		"inventory": inventory,
		"timestamp": Time.get_unix_time_from_system()
	}
	
	var json_payload: String = JSON.stringify(save_dict)
	return SteamManager.save_cloud_file(SAVE_PATH, json_payload)

## Charger la progression
func load_player_data() -> Dictionary:
	if not SteamManager.cloud_file_exists(SAVE_PATH):
		print("Aucune sauvegarde cloud trouvée.")
		return {}
		
	var json_payload: String = SteamManager.load_cloud_file(SAVE_PATH)
	if json_payload.is_empty():
		return {}
	
	var json = JSON.new()
	if json.parse(json_payload) == OK:
		return json.data
	return {}

## Supprimer une sauvegarde Cloud
func delete_player_save() -> bool:
	return SteamManager.delete_cloud_file(SAVE_PATH)
```

### 3.3 Rich Presence Dynamique (Statut dans la liste d'amis Steam)
```gdscript
extends Node

# Dans le Menu Principal
func _ready() -> void:
	SteamManager.set_status_presence("Dans le Menu Principal")

# Lors du lancement d'un niveau
func enter_dungeon(dungeon_name: String, floor_num: int) -> void:
	var status_str = "Explore %s (Étage %d)" % [dungeon_name, floor_num]
	SteamManager.set_status_presence(status_str)

# Combat contre un Boss
func enter_boss_room(boss_name: String) -> void:
	SteamManager.set_status_presence("Combat de Boss : %s" % boss_name)
```

### 3.4 Menu Pause & Overlay Steam
```gdscript
extends Control

func _on_open_friends_pressed() -> void:
	SteamManager.open_overlay("Friends")

func _on_open_achievements_pressed() -> void:
	SteamManager.open_overlay("Achievements")

func _on_open_community_pressed() -> void:
	SteamManager.open_overlay("Community")

func _on_open_store_pressed() -> void:
	SteamManager.open_overlay_url("https://store.steampowered.com/app/VOTRE_APPID")
```

---

## 📚 4. Référence Complète de l'API & Signaux

### 4.1 Variables du Singleton `SteamManager`
- `VERSION` (`String`) : Version du wrapper (`"1.0.1"`).
- `is_steam_initialized` (`bool`) : `true` si connecté à l'API Steam.
- `is_mock_mode` (`bool`) : `true` si en mode simulation hors-ligne.
- `app_id` (`int`) : AppID Steam configuré (défaut : `480`).
- `steam_id` (`int`) : Steam ID 64-bit du joueur.
- `persona_name` (`String`) : Pseudo du profil Steam.

### 4.2 Signaux
```gdscript
signal steam_initialized(success: bool, persona_name: String)
signal achievement_unlocked(achievement_name: String)
signal stat_updated(stat_name: String, new_value: int)
signal cloud_save_completed(file_name: String, success: bool)
signal overlay_toggled(active: bool)
```

### 4.3 Méthodes Générales & Utilisateur
```gdscript
initialize_steam(custom_app_id: int = -1) -> bool
get_steam_id() -> int
get_persona_name() -> String
```

### 4.4 Méthodes Succès & Stats
```gdscript
unlock_achievement(api_name: String) -> bool
clear_achievement(api_name: String) -> bool
is_achievement_unlocked(api_name: String) -> bool
set_stat_int(api_name: String, value: int) -> bool
get_stat_int(api_name: String) -> int
store_stats() -> bool
```

### 4.5 Méthodes Cloud Save
```gdscript
save_cloud_file(file_name: String, content: String) -> bool
load_cloud_file(file_name: String) -> String
delete_cloud_file(file_name: String) -> bool
cloud_file_exists(file_name: String) -> bool
```

### 4.6 Méthodes Rich Presence & Overlay
```gdscript
set_rich_presence(key: String, value: String) -> bool
set_status_presence(status_text: String) -> void
clear_rich_presence() -> void
open_overlay(dialog: String = "Friends") -> void
open_overlay_url(url: String) -> void
```

---

## 📦 5. Exportation & Déploiement (Windows, Mac, Linux, Steam Deck)

### 5.1 Fichiers Requis lors des Tests Locaux
Garder le fichier `steam_appid.txt` (contenant `480` ou votre AppID) à la racine de votre dossier de projet lors des tests dans l'éditeur.

### 5.2 Exportation de la Build Finale pour Steam (SteamPipe)
1. Exporter votre jeu depuis Godot 4 (**Projet** ➔ **Exporter**).
2. Vérifier que la bibliothèque Steam API correspondante est incluse dans le dossier d'export :
   - **Windows** : `steam_api64.dll` (ou `godotsteam.dll`)
   - **Linux / Steam Deck** : `libsteam_api.so`
   - **macOS** : `libsteam_api.dylib`
3. **Important pour SteamPipe** : Retirez le fichier `steam_appid.txt` du paquet final envoyé sur Steam. Lorsque le jeu est lancé depuis le client Steam, Steam injecte automatiquement l'AppID.

---

## ❓ 6. Guide de Dépannage & FAQ Développeur

### Q1 : `SteamManager.is_steam_initialized` renvoie `false` (Mode Mock). Pourquoi ?
- **Cause 1** : L'application Steam desktop est fermée.  
  *Solution* : Lancez le client Steam et connectez-vous.
- **Cause 2** : Le fichier `steam_appid.txt` est absent de la racine du projet lors du test local.  
  *Solution* : Créez un fichier texte `steam_appid.txt` contenant `480` à la racine.
- **Cause 3** : L'extension GodotSteam n'est pas activée.  
  *Solution* : Installez GodotSteam depuis l'AssetLib ou godotsteam.com.

### Q2 : Le succès se débloque en jeu, mais n'apparaît pas sur mon profil Steam.
- Vérifiez que l'**ID de l'API** du succès dans `unlock_achievement("MON_ID")` correspond **exactement** (respect de la casse) à l'ID déclaré dans le tableau de bord Steamworks Partner.
- Assurez-vous d'avoir cliqué sur **Publier les modifications** dans le portail Steamworks.

### Q3 : Comment réinitialiser tous les succès pour tester à nouveau ?
Utilisez la méthode `clear_achievement` dans votre code :
```gdscript
SteamManager.clear_achievement("ACH_KILL_FINAL_BOSS")
```
Ou dans la console du client Steam (Win + R ➔ `steam://open/console`) :
```text
achievement_clear 480 ACH_KILL_FINAL_BOSS
```

### Q4 : Est-ce que SteamWorks Express fonctionne sur Steam Deck ?
Oui ! Steam Deck exécute SteamOS (basé sur Linux Arch/Proton). `SteamManager` fonctionne de manière 100% transparente sur Steam Deck sans aucune modification de code.

---

## 🤖 7. Intégration Automatisée par Assistant IA (AGENTS.md)

Si vous développez avec un assistant IA (Antigravity, Cursor, Gemini, Claude, Copilot, ChatGPT), vous pouvez **délégué 100% de l'intégration Steamworks** à votre agent IA en lui fournissant simplement le fichier [`AGENTS.md`](file:///c:/Dev/SteamWorks%20Express%20for%20Godot%204/AGENTS.md).

### 7.1 Pourquoi utiliser `AGENTS.md` avec votre IA ?
Le fichier `AGENTS.md` contient le protocole strict et les instructions opérationnelles que l'IA doit suivre :
- **Zéro crash** : L'IA apprend qu'elle doit toujours passer par `SteamManager` et ne jamais appeler l'API `Steam` brute directement.
- **Règles de code** : L'IA sait qu'elle n'a pas besoin d'ajouter de blocs `if Steam != null` superflus dans votre code de jeu, car `SteamManager` gère les replis hors-ligne automatiquement.

### 7.2 Prompts Prêts à l'Emploi pour votre Assistant IA

Voici des exemples de prompts que vous pouvez copier-coller directement à votre IA dans votre IDE (ex: Cursor, Antigravity) :

#### Prompt 1 : Intégrer SteamWorks Express dans un projet existant
> *"Lis le fichier `AGENTS.md` et configure le projet pour utiliser SteamWorks Express. Inscris `SteamManager` sous Autoload dans `project.godot` et vérifie la présence de `steam_appid.txt` avec l'AppID 480."*

#### Prompt 2 : Ajouter des Succès Automatiquement
> *"Lis `AGENTS.md`. Dans le script `res://scenes/victory_screen.gd`, utilise `SteamManager.unlock_achievement("ACH_WIN_GAME")` lorsque le joueur termine le niveau."*

#### Prompt 3 : Automatiser le Cloud Save
> *"Consulte `AGENTS.md`. Modifie mon script `SaveManager.gd` pour sauvegarder automatiquement le dictionnaire `player_data` au format JSON dans le Steam Cloud avec `SteamManager.save_cloud_file("save.json", content)`."*
