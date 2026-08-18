# 🛠️ Guide d'Intégration Concrète pour Développeurs (Advice2Dev)

> **SteamWorks Express for Godot 4 (v1.0.0)**  
> Ce guide explique pas à pas comment intégrer et utiliser `SteamManager` dans n'importe quel jeu Godot 4.

---

## ⚡ 1. Intégration dans un projet Godot 4 (En 3 étapes)

### Étape 1 : Glisser-déposer le dossier `addons`
Copiez le dossier `addons/steamworks_express` directement dans le dossier `res://addons/` de votre jeu Godot 4.

### Étape 2 : Activer le Plugin
Dans l'éditeur Godot 4 :
1. Allez dans **Projet** ➔ **Paramètres du projet** ➔ Onglet **Plugins**.
2. Cochez **Activer** à côté de **SteamWorks Express**.
3. *C'est tout !* Le singleton `SteamManager` est automatiquement disponible partout dans votre code via le chemin `/root/SteamManager` (ou simplement `SteamManager`).

### Étape 3 : Installer GodotSteam (Pour les builds de production)
- Téléchargez l'addon **GodotSteam** depuis l'**AssetLib** de Godot ou depuis [godotsteam.com](https://godotsteam.com).
- Si GodotSteam n'est pas présent lors du développement local, `SteamManager` bascule automatiquement en **Mode Mock (Simulation)** sans faire planter le jeu.

---

## 💻 2. Exemples Concrets d'Utilisation dans un Jeu

### Cas n°1 : Débloquer un Succès (ex: Vaincre un Boss ou Finir un niveau)

Dans le script de votre Boss ou de votre contrôleur de fin de niveau :

```gdscript
extends CharacterBody2D

signal boss_defeated

func _on_boss_health_depleted() -> void:
	print("Boss vaincu !")
	
	# 🏆 1 ligne suffit pour débloquer le succès Steam
	SteamManager.unlock_achievement("ACH_KILL_FINAL_BOSS")
```

---

### Cas n°2 : Sauvegarde & Chargement Automatique dans le Steam Cloud

Dans votre script de gestion de sauvegarde (`SaveSystem.gd`) :

```gdscript
extends Node

const SAVE_FILE_NAME: String = "player_save.json"

## Sauvegarder la progression du joueur
func save_game(player_data: Dictionary) -> void:
	var json_string = JSON.stringify(player_data)
	
	# ☁️ Sauvegarde dans le Steam Cloud
	var success = SteamManager.save_cloud_file(SAVE_FILE_NAME, json_string)
	if success:
		print("Partie sauvegardée sur Steam Cloud avec succès !")

## Charger la progression du joueur
func load_game() -> Dictionary:
	# ☁️ Relecture depuis le Steam Cloud
	var json_string = SteamManager.load_cloud_file(SAVE_FILE_NAME)
	
	if json_string.is_empty():
		print("Aucune sauvegarde distante trouvée, création d'une nouvelle partie.")
		return {"level": 1, "coins": 0}
	
	var json = JSON.new()
	var parse_result = json.parse(json_string)
	if parse_result == OK:
		return json.data
	
	return {}
```

---

### Cas n°3 : Afficher le Statut du Joueur dans la Liste d'Amis Steam (Rich Presence)

Mettez à jour le statut au changement de scène ou d'état de jeu :

```gdscript
# Dans le script de votre Menu Principal
func _ready() -> void:
	SteamManager.set_status_presence("Dans le Menu Principal")

# Dans le script d'un Niveau de Donjon
func _on_level_entered(level_name: String) -> void:
	SteamManager.set_status_presence("Explore : " + level_name)

# Lors d'un combat contre un boss
func _on_boss_fight_started() -> void:
	SteamManager.set_status_presence("En combat contre le Dragon !")
```

---

### Cas n°4 : Statistiques du Joueur (Nombre d'ennemis tués, Score)

Incrémentez et enregistrez les statistiques de jeu :

```gdscript
var total_kills: int = 0

func _on_enemy_killed() -> void:
	total_kills += 1
	
	# 📊 Mettre à jour la statistique d'ennemis tués sur Steam
	SteamManager.set_stat_int("stat_total_kills", total_kills)
```

---

### Cas n°5 : Ouvrir l'Overlay Steam depuis le Menu Pause

Dans le script de votre UI / Menu Pause :

```gdscript
extends Control

func _on_friends_button_pressed() -> void:
	# Opens the Steam Friends / Invite Overlay
	SteamManager.open_overlay("Friends")

func _on_community_button_pressed() -> void:
	# Opens the game's Community Hub on Steam
	SteamManager.open_overlay("Community")

func _on_store_button_pressed() -> void:
	# Opens a web page in the Steam browser overlay
	SteamManager.open_overlay_url("https://store.steampowered.com/app/VOTRE_APPID")
```

---

## 🛡️ 3. Bonnes Pratiques pour le Déploiement

1. **Passer à l'AppID réel de votre jeu** :
   - Pour les tests locaux : Conservez le fichier `steam_appid.txt` avec `480` (Spacewar).
   - Lors de la préparation de votre build finale sur Steamworks : Remplacez `480` par votre propre AppID Steam attribué par Valve.
   
2. **Gestion des joueurs Hors-Ligne** :
   - Aucune vérification manuelle n'est requise dans votre code de jeu. Si un joueur lance votre jeu sans connexion Internet ou sans l'application Steam ouverte, `SteamManager` bascule automatiquement en mode **Mock/Simulé** sans générer d'erreurs ou de plantages.

3. **Événements & Signaux** :
   - Vous pouvez vous connecter aux signaux globaux pour réagir aux événements Steam dans vos UIs :
     ```gdscript
     SteamManager.steam_initialized.connect(func(success, persona_name):
         print("Steam connecté : ", persona_name if success else "Hors-ligne")
     )
     ```
