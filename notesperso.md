# 📝 Notes Personnelles & Carnet de Bord Produit (NotesPerso)

> **Produit** : SteamWorks Express for Godot 4 (v1.0.0)  
> **Objectif Financier** : 1 000 € net sous 30 jours  
> **Cible** : Développeurs indépendants et solo-devs travaillant sur Godot 4.x  
> 🗺️ **Feuille de Route Détaillée (Stratégie Freemium & B2B)** : Voir [`roadmap.md`](file:///c:/Dev/SteamWorks%20Express%20for%20Godot%204/roadmap.md)

---

## 📑 Table des Matières

1. [Vue d'Ensemble & Positionnement](#1-vue-densemble--positionnement)
2. [Forces & Limites du Produit (Avantages / Inconvénients)](#2-forces--limites-du-produit-avantages--inconvénients)
3. [Évolutions Futures & Roadmap Produit (v1.1 ➔ v2.0 PRO)](#3-évolutions-futures--roadmap-produit-v11--v20-pro)
4. [Modèle Économique & Stratégie Financière](#4-modèle-économique--stratégie-financière)
5. [Arguments Marketing & USPs Concurrentiels](#5-arguments-marketing--usps-concurrentiels)
6. [Guide de Maintenance & Pérennité du Code](#6-guide-de-maintenance--pérennité-du-code)

---

## 📌 1. Vue d'Ensemble & Positionnement

- **Problème résolu** : L'intégration native de Steamworks dans Godot 4 via GodotSteam brut est complexe, nécessite de lire des dizaines de pages de doc C++/GDScript, génère des crashs si Steam est fermé et demande du code boilerplate verbeux.
- **Solution apportée** : Un wrapper GDScript autonome ultra-léger (< 500 LOC) avec singleton Autoload (`SteamManager`), bascule automatique en mode simulation hors-ligne (Mock Mode) et protocole d'intégration assistée par IA (`AGENTS.md`).

---

## ⚖️ 2. Forces & Limites du Produit (Avantages / Inconvénients)

### ✅ AVANTAGES (Forces Majeures)

1. **Mode Fail-Safe / Zero-Crash (Sécurité Anti-Plantage)** :
   - Si Steam est fermé ou si l'extension GodotSteam n'est pas installée lors du dev local, `SteamManager` bascule en **Mode Mock**. Le jeu continue de tourner sans aucun crash ni message d'erreur rouge dans la console.
2. **API GDScript "1-Line" Simplifiée** :
   - Méthodes ultra-lisibles en 1 ligne (`unlock_achievement()`, `set_stat_int()`, `save_cloud_file()`, `set_status_presence()`, `open_overlay()`).
3. **Pionnier de l'Intégration Assistants IA (`AGENTS.md`)** :
   - Premier et seul asset Steamworks Godot 4 incluant un protocole d'instructions IA pour Cursor, Antigravity, Gemini, Claude, Copilot.
4. **Starter Kit Complet avec Démo Visuelle** :
   - Inclut la scène `demo_scene.tscn` avec interface sombre, console de logs horodatés et fichier `steam_appid.txt` pré-configuré (AppID 480).
5. **Gain de Temps Vendeur (Time-to-Market)** :
   - Économise environ 10 heures de développement et de lecture de documentation C++ pour seulement 12,99 €.

---

### ❌ INCONVÉNIENTS (Limites v1.0.0 & Points d'Attention)

1. **Périmètre v1.0.0 centré Solo-Joueur** :
   - La version v1.0.0 gère les Succès, Stats, Cloud Save, Rich Presence et Overlay, mais n'inclut pas encore le multijoueur P2P ou les Lobbies (prévus pour la v2.0 PRO).
2. **Dépendance aux Binaires GodotSteam en Production** :
   - Pour les exports de jeux finaux, l'utilisateur doit inclure les bibliothèques natives (`steam_api64.dll`, `libsteam_api.so`, `libsteam_api.dylib`).
3. **Configuration Manuelle Obligatoire sur Steamworks Partner** :
   - Le wrapper simplifie le code GDScript, mais le développeur doit tout de même déclarer les IDs de ses succès et stats sur le portail web de Valve.

---

## 🗺️ 3. Évolutions Futures & Roadmap Produit (v1.1 ➔ v2.0 PRO)

```
[v1.0.0 Actuel] ──➔ [v1.1 Leaderboards] ──➔ [v1.2 Composants UI] ──➔ [v2.0 Pack PRO Multijoueur]
```

### 🎯 Étape 1 : Version v1.1 — Leaderboards (Classements en Ligne)
- **Fonctionnalités** :
  - `SteamManager.upload_score("HighScores", score_val)`
  - `SteamManager.get_top_scores("HighScores", top_count)`
- **Objectif commercial** : Faire monter le prix de l'asset de 14.99 $ à **19.99 $**.

### 🎨 Étape 2 : Version v1.2 — Composants UI "Plug & Play" Prêts à Déposer
- **Scènes UI pré-fabriquées à inclure** :
  - `SteamAchievementPopup.tscn` : Notification visuelle personnalisable en jeu lors d'un déblocage de succès.
  - `SteamLeaderboardUI.tscn` : Tableau de classement complet prêt à l'emploi.
  - `SteamInviteButton.tscn` : Bouton d'invitation d'amis pour l'overlay.

### 🎮 Étape 3 : Version v1.3 — Steam Input & Glyph Mapping
- **Fonctionnalité** : Détection automatique et affichage des icônes de manettes (Xbox, PlayStation DualSense, Nintendo Switch Pro, Steam Deck).

### 📦 Étape 4 : Version v1.5 — Steam Workshop & UGC (Mods / Cartes)
- **Fonctionnalités** : Téléchargement et publication de cartes ou mods de la communauté via `SteamManager.download_workshop_item()`.

### 🚀 Étape 5 : Version v2.0 — Pack PRO Multijoueur P2P & Lobbies
- **Fonctionnalités** : Création de lobbies, invitation d'amis via l'overlay Steam, matchmaking P2P sans serveur dédié.
- **Modèle Commercial** : Vente d'une version **SteamWorks Express PRO** à **29.99 $ - 49.99 $** (marché du multijoueur Godot 4 très demandeur).

---

## 💰 4. Modèle Économique & Stratégie Financière

### Grille Tarifaire
- **Prix Régulier** : **14.99 $** (~12,99 €)
- **Offre Early Bird (Lancement)** : **9.99 $** (~8,99 €) pendant 7 jours ou pour les 30 premières ventes.
- **Prestation d'Intégration Sur-Mesure (Upsell)** : **150 €** par prestation (intégration sous 48h dans le jeu du client).

### Simulation d'Objectif Financier (30 Jours)
| Canal | Volume | Prix Unitaire Net | Total Net |
| :--- | :---: | :---: | :---: |
| Ventes d'Asset Itch.io / Gumroad | 70 ventes | ~12,00 € | **840 €** |
| Prestations d'intégration sur-mesure | 2 commandes | 150,00 € | **300 €** |
| **TOTAL ESTIMÉ** | | | **1 140 € Net** |

---

## 📣 5. Arguments Marketing & USPs Concurrentiels

### Les 5 Arguments Clés contre la concurrence GitHub / Open-Source :
1. **Zero-Crash Fail-Safe** : Si Steam est fermé, le jeu ne plante pas (Mode Mock automatique).
2. **1-Line API** : Moins de 500 lignes de code claires contre des milliers de lignes de boilerplate GodotSteam C++.
3. **AI-Ready (`AGENTS.md`)** : Optimisé pour générer du code sans bug via Cursor, Antigravity, Gemini ou Claude.
4. **Starter Kit Complet** : Scène de démo visuelle sombre avec console de logs en direct.
5. **Time-to-Market** : 10 heures de travail et de maux de tête économisés pour seulement 12,99 €.

---

## 🛠️ 6. Guide de Maintenance & Pérennité du Code

- **Rétrocompatibilité GDScript** :
  `SteamManager.gd` utilise l'inspection dynamique (`has_method()`, `has_signal()`, gestion souple des types `Dictionary` / `PackedByteArray`). Cela garantit que le wrapper continuera de fonctionner même après des mises à jour majeures de Godot 4 ou de GodotSteam.
- **Procédure de mise à jour de l'archive ZIP** :
  Pour régénérer l'archive de vente sous Windows PowerShell :
  ```powershell
  Compress-Archive -Path 'addons', 'scenes', 'project.godot', 'steam_appid.txt', 'README.md', 'advice2dev.md', 'AGENTS.md', 'history.md', 'LICENSE' -DestinationPath 'SteamWorks_Express_v1.0.0.zip' -Force
  ```
