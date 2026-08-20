# 🤖 AGENTS.md - Instructions pour Agents IA (AI Coding Assistant Protocol)

> **SteamWorks Express for Godot 4 (v1.0.1)**  
> Ce document définit le protocole opérationnel et les règles d'intégration pour les assistants IA (Antigravity, Gemini, Claude, Cursor) travaillant sur ou avec ce projet.

---

## 🎯 1. Vue d'Ensemble du Projet

- **Rôle** : Wrapper GDScript ultra-léger et autonome autour de l'API Steamworks pour Godot 4.
- **Singleton Autoload Principal** : `SteamManager` (`res://addons/steamworks_express/steam_manager.gd`).
- **Principe Clé** : `SteamManager` gère de manière autonome la détection de GodotSteam, le démarrage de l'API, la boucle de callbacks `Steam.run_callbacks()` (avec mise en cache optimisée sans réflexion par frame) et le **Mode Mock (Simulation)** en cas d'absence de Steam ou de GodotSteam.
- **Sécurité Cycle de Vie** : `SteamManager` intercepte automatiquement la fermeture de la fenêtre (`NOTIFICATION_WM_CLOSE_REQUEST`) pour synchroniser les succès et stats (`store_stats()`) avant l'arrêt du processus.

---

## 🛠️ 2. Protocole de Configuration d'un Projet Client par l'Agent IA

Lorsqu'un agent IA doit intégrer SteamWorks Express dans le projet d'un utilisateur :

### Étape 1 : Vérifier la Structure des Fichiers
S'assurer que le dossier `addons/steamworks_express/` est présent à la racine `res://addons/`.

### Étape 2 : Configurer `project.godot`
S'assurer que le Singleton Autoload est inscrit sous `[autoload]` :
```ini
[autoload]

SteamManager="*res://addons/steamworks_express/steam_manager.gd"
```

### Étape 3 : Fichier `steam_appid.txt` pour les Tests Locaux
S'assurer qu'un fichier `steam_appid.txt` contenant `480` (ou l'AppID réel du développeur) existe à la racine du projet (`res://steam_appid.txt`).

---

## 💻 3. Guide des Commandes GDScript pour l'Agent IA

Lors de la rédaction ou modification du code GDScript du jeu de l'utilisateur, l'agent IA doit utiliser **exclusivement** les API du singleton `SteamManager` comme suit :

### 3.1 Gestion des Succès (Achievements)

- **Débloquer / Créer la validation d'un succès** :
  ```gdscript
  SteamManager.unlock_achievement("ACH_API_NAME")
  ```
- **Réinitialiser / Supprimer un succès** :
  ```gdscript
  SteamManager.clear_achievement("ACH_API_NAME")
  ```
- **Vérifier si un succès est débloqué** :
  ```gdscript
  if SteamManager.is_achievement_unlocked("ACH_API_NAME"):
      print("Succès débloqué !")
  ```

### 3.2 Gestion des Statistiques (Stats)

- **Mettre à jour / Écrire une statistique entière** :
  ```gdscript
  SteamManager.set_stat_int("stat_kills", 50)
  ```
- **Lire une statistique entière** :
  ```gdscript
  var kills: int = SteamManager.get_stat_int("stat_kills")
  ```
- **Forcer la synchronisation manuelle des stats avec les serveurs Steam** :
  ```gdscript
  SteamManager.store_stats()
  ```

### 3.3 Sauvegarde & Chargement Cloud (Steam Remote Storage)

- **Écrire un fichier de sauvegarde Cloud (JSON / Texte)** :
  ```gdscript
  var success: bool = SteamManager.save_cloud_file("user_save.json", json_string)
  ```
- **Lire un fichier depuis le Cloud** :
  ```gdscript
  var content: String = SteamManager.load_cloud_file("user_save.json")
  ```
- **Vérifier l'existence d'un fichier Cloud** :
  ```gdscript
  if SteamManager.cloud_file_exists("user_save.json"):
      # ...
  ```
- **Supprimer un fichier Cloud** :
  ```gdscript
  SteamManager.delete_cloud_file("user_save.json")
  ```

### 3.4 Rich Presence (Statut Liste d'Amis)

- **Changer le statut affiché dans Steam** :
  ```gdscript
  SteamManager.set_status_presence("Combat contre le Boss Final")
  ```
- **Effacer la Rich Presence** :
  ```gdscript
  SteamManager.clear_rich_presence()
  ```

### 3.5 Overlay Steam

- **Ouvrir une fenêtre de l'overlay** (`"Friends"`, `"Achievements"`, `"Community"`) :
  ```gdscript
  SteamManager.open_overlay("Friends")
  ```
- **Ouvrir une URL dans le navigateur d'Overlay** :
  ```gdscript
  SteamManager.open_overlay_url("https://store.steampowered.com/app/480")
  ```

---

## 📡 4. Écoute des Signaux

L'agent IA peut connecter des nœuds de l'UI ou des systèmes de jeu aux signaux de `SteamManager` :

```gdscript
func _ready() -> void:
    SteamManager.steam_initialized.connect(_on_steam_initialized)
    SteamManager.achievement_unlocked.connect(_on_achievement_unlocked)
    SteamManager.stat_updated.connect(_on_stat_updated)
    SteamManager.cloud_save_completed.connect(_on_cloud_save_completed)
    SteamManager.overlay_toggled.connect(_on_overlay_toggled)

func _on_steam_initialized(success: bool, persona_name: String) -> void:
    print("Statut Steam : ", "Connecté sous " + persona_name if success else "Mode Hors-ligne (Mock)")

func _on_achievement_unlocked(ach_name: String) -> void:
    print("Notification UI : Succès débloqué -> ", ach_name)
```

---

## 🧪 5. Validation & Exécution de la Scène de Démo

Pour vérifier la validité de l'installation :
1. La scène de démonstration interactive se trouve dans `res://scenes/demo_scene.tscn`.
2. Son contrôleur associé est `res://scenes/demo_scene.gd`.
3. L'exécution de cette scène permet de valider visuellement la connexion Steam API, l'état `ONLINE` ou `MOCK MODE`, les signaux et la console de logs en temps réel.

---

## ⛔ 6. Garde-fous & Règles de Code pour l'Agent IA

1. **Interdiction de contourner `SteamManager`** : Ne jamais appeler directement l'objet `Steam` brut dans les scripts du jeu du développeur. Passer toujours par `SteamManager` pour garantir le fonctionnement hors-ligne (Mock Mode).
2. **Pas de Null-Check redondants dans le code de jeu** : `SteamManager` gère en interne les vérifications `if _steam_ref != null` et les replis Mock. Le code utilisateur peut appeler `SteamManager.unlock_achievement(...)` directement sans try/catch.
3. **Format des fichiers Cloud** : Privilégier le format `JSON.stringify()` et `JSON.parse()` pour les sauvegardes texte inter-plateformes.
