# 🗺️ Master Plan & Vision Long-Terme : De Wrapper Steam à l'Écosystème Indé Ultime

> **Projet** : SteamWorks Express ➔ **Express Game Engine Suite**  
> **Horizon Temporel** : 2026 – 2030 (Plan Stratégique à 5 Ans)  
> **Nature du Document** : *Confidentiel / Vision Fondateur & Stratégie d'Entreprise*  
> **Statut** : Document Maître  

---

## 🧭 L'Étoile du Berger (The North Star)

> **Ne pas être un simple plugin de plus, mais devenir l'infrastructure logicielle et le partenaire technique incontournable de tout développeur qui commercialise un jeu indépendant sur Godot 4 et au-delà.**

L'industrie du jeu vidéo indépendant souffre d'une fracture majeure : **les créateurs savent concevoir des jeux artistiques et amusants, mais butent violemment sur la plomberie commerciale et technique** (SDKs plateformes, cross-play, conformité consoles, serveurs multijoueurs, LiveOps et algorithmes de visibilité).

Nous allons combler ce gouffre étape par étape, en construisant une marque de confiance d'abord gratuite, puis lucrative, puis systémique.

---

## 🌌 La Matrice d'Évolution : Les 4 Horizons

```mermaid
timeline
    title La Trajectoire 2026 - 2030 : Du Wrapper au Studio-Éditeur
    section Horizon 1 : 2026
        Lancement v1 Free : Acquisition massive & Notoriété
        v2.0 PRO : Multijoueur P2P & UI Kit ($39)
        Missions B2B : Intégrations & Audits Steam Deck
    section Horizon 2 : 2027
        Unified Express SDK : Steam + Epic (EOS) + GOG + Consoles
        GDExtension C++ Native : Performance & Zéro-Compil
        Express Cloud : Save Encryption & Anti-Cheat
    section Horizon 3 : 2028
        Express LiveOps SaaS : Analytics, Remote Config, A/B Testing
        Matchmaking Cloud : Relais serveurs dédiés & Tournois
        Abonnement Studio Pro : $29-$99/mois/jeu
    section Horizon 4 : 2029-2030
        Publishing-as-a-Service : Portage consoles & Co-production
        Tech-Driven Publishing : Détection des pépites via Deal-flow
        Proprietary Games : Jeux internes propulsés par notre stack
```

---

## 📍 Horizon 1 (Mois 1 à 6) : Le Monopole d'Usage Godot 4 & Steam

### 🎯 Objectif : Devenir le standard absolu de Steam sur Godot 4.
Quand un développeur ouvre un projet Godot et tape "Steam", `SteamWorks Express` doit être la seule réponse évidente.

### Piliers d'Action :
1. **v1.0.0 Free (Lead Magnet Viral)** :
   - Publication sur Godot Asset Library, GitHub, Itch.io.
   - Standardisation du protocole [`AGENTS.md`](file:///c:/Dev/SteamWorks%20Express%20for%20Godot%204/AGENTS.md) (les IAs écrivent nativement du code pour notre wrapper).
   - Objectif : **1 000+ développeurs actifs, 500+ étoiles GitHub**.

2. **v2.0.0 PRO (Commercialisation Asset $39.99)** :
   - **`SteamMultiplayerPeer` natif** : Le multijoueur P2P SteamSockets clé en main (résout le plus gros cauchemar technique des devs Godot).
   - **Lobby Manager & UI Kit animé** : Matchmaking, invitations overlay, toasts de succès.
   - Objectif : **1 500 € à 3 000 € / mois de revenus passifs**.

3. **Prestations de Services B2B (Validation du Marché)** :
   - Missions d'intégration d'urgence avant sortie Steam (500 € – 1 500 € / mission).
   - Audit de conformité Steam Deck Verified.
   - Objectif : **Générer du cash-flow immédiat et recueillir les vrais besoins des studios**.

---

## 🌐 Horizon 2 (Mois 6 à 18) : L'Écosystème Cross-Plateforme ("Unified Online SDK")

### 🎯 Objectif : Sortir du carcan Steam et unifier toutes les plateformes de distribution.
Les développeurs qui réussissent ne sortent pas uniquement sur Steam : ils sortent sur **Epic Games Store, GOG, Nintendo Switch, PlayStation 5 et Xbox Series**.

### Produits Clés :
1. **`Unified Express SDK` (L'API Universelle)** :
   - Une seule ligne de code GDScript pour toutes les plateformes :
     ```gdscript
     # S'adapte automatiquement selon l'export (Steam, Epic Online Services, GOG, Switch)
     ExpressOnline.unlock_achievement("ACH_WIN")
     ExpressOnline.save_cloud("save.dat", data)
     ExpressOnline.join_matchmaking()
     ```
2. **Support d'Epic Online Services (EOS) & Crossplay** :
   - Permettre à un joueur Steam de jouer avec un joueur Epic Games Store ou Console sans changer de serveur.
3. **Packaging GDExtension C++ / Rust Pré-compilé** :
   - Offrir un module binaire ultra-rapide, sans aucune configuration manuelle de DLLs, 100% plug & play pour PC/Mac/Linux/Steam Deck/Consoles.
4. **Modèle Économique Horizon 2** :
   - Licence "Studio Multi-Plateforme" : **99 $ – 199 $** (paiement unique ou bundle).
   - Contrats de portage console avec des éditeurs indés (3 000 € – 8 000 € par portage).

---

## ☁️ Horizon 3 (Mois 18 à 36) : Express LiveOps & SaaS pour Jeux Vidéo

### 🎯 Objectif : Récurrence & Scalabilité (MRR - Monthly Recurring Revenue).
Les assets vendus à l'acte ont un plafond. La véritable valorisation d'entreprise repose sur le **SaaS (Software-as-a-Service)**.

### Produits SaaS :
```
┌─────────────────────────────────────────────────────────────┐
│                 EXPRESS LIVEOPS CLOUD                       │
├──────────────────────────────┬──────────────────────────────┤
│ 📊 Telemetry & Analytics     │ ⚙️ Remote Config & A/B Test  │
│ - Taux de rétention D1/D7    │ - Ajuster l'équilibrage      │
│ - Heatmaps de mort / crashs  │   sans réexporter de build   │
│ - Métriques de completion    │ - Événements saisonniers     │
├──────────────────────────────┼──────────────────────────────┤
│ 🛡️ Anti-Cheat & Chiffrement  │ 🌐 Serveurs Dédiés Cloud     │
│ - Chiffrement Cloud Save AES │ - Matchmaking compétitif     │
│ - Détection memory hack      │ - Orchestration de serveurs  │
└──────────────────────────────┴──────────────────────────────┘
```

### Modèle Économique Horizon 3 :
* **Plan Indie (Gratuit jusqu'à 1 000 MAU)** : Adoption massive.
* **Plan Pro ($29 / mois / jeu)** : Analytics avancées, Remote Config, Sauvegardes chiffrées.
* **Plan Studio ($99 à $299 / mois)** : Serveurs dédiés, support SLA 24/7, multi-sièges.
* **Potentiel MRR** : 100 studios abonnés = **~5 000 € à 10 000 € / mois récurrents**.

---

## 👑 Horizon 4 (Année 3 à 5) : Le Modèle "Tech-Driven Publishing" (Édition Hybride)

### 🎯 Objectif : Transformer l'infrastructure en empire de production et d'édition.

### Pourquoi nous aurons un avantage déloyal (Unfair Advantage) :
1. **Le Deal-Flow Propriétaire** :
   - En fournissant l'infrastructure à des milliers de jeux Godot, nous savons **exactement** quels jeux ont la meilleure rétention, les meilleures mécaniques et la communauté la plus engagée bien avant qu'ils ne sortent.
2. **L'Usine Technique Prête à l'Emploi** :
   - Nous pouvons signer des jeux à fort potentiel et leur fournir en 1 semaine : Multijoueur Steam/EOS, portage Switch/PS5, certification Steam Deck, QA, et marketing algorithmique.
3. **Le Modèle de Partage de Revenus (Rev-Share)** :
   - Au lieu de vendre des services à 1 000 €, nous co-éditons des pépites contre **15% à 30% des revenus bruts** du jeu.
   - Un seul jeu indé à succès (ex: 50 000 ventes à 15 € = 750 000 €) rapporte **110 000 € à 225 000 €**.

---

## 💰 Projection Financière & Métriques Clés (5 Ans)

| Étape | Horizon | Source Principale de Revenus | Revenu Mensuel Ciblé | Valorisation Entreprise |
| :--- | :---: | :--- | :---: | :---: |
| **Phase 1** | H1 (2026) | v2 PRO ($39) + Services B2B locaux | **2 000 € – 5 000 €** | Bootstrapped (~30k€) |
| **Phase 2** | H2 (2027) | Bundles Multi-Platformes + Portages Consoles | **8 000 € – 15 000 €** | **150 000 € – 300 000 €** |
| **Phase 3** | H3 (2028) | SaaS LiveOps (MRR) + Licences Studio | **20 000 € – 45 000 €** | **1,5 M€ – 3 M€** (Multiple SaaS x6) |
| **Phase 4** | H4 (2029+) | Édition Hybride + Rev-Share Catalogue | **50 000 € – 150 000 €+** | **5 M€ – 15 M€+** |

---

## 🛡️ Les 3 Garde-Fous pour Rester Réaliste (Reality Check)

Pour que cette ambition ne devienne pas une illusion, 3 règles d'or absolues doivent guider chaque décision :

### 1. Règle du Séquençage Strict (Ne pas sauter d'étape)
> **On ne commence pas l'Horizon 2 tant que l'Horizon 1 n'est pas un succès d'usage incontestable.**  
Si v1.0.0 n'a pas 500 utilisateurs actifs et que la v2.0 PRO ne génère pas ses premières ventes, il est interdit de coder EOS ou du SaaS. L'excellence sur un micro-problème (Steam sur Godot 4) est la fondation de tout l'édifice.

### 2. Financement par le Client (Zéro Dette / Bootstrapping)
> Chaque nouvel étage est financé par les bénéfices de l'étage précédent. Les prestations de services B2B de l'Horizon 1 financent le développement de l'Horizon 2.

### 3. Obsession de l'Expérience Développeur (DX)
> Si un système met plus de 60 secondes à être intégré, c'est un échec. La force de la marque "Express" est la simplicité radicale face à des technologies complexes.

---

## 🏁 Feuille de Route Opérationnelle Immédiate (90 Jours)

```
[Mois 1 : Lancement v1.0 Free] ➔ [Mois 2 : Traction & B2B] ➔ [Mois 3 : Release v2.0 PRO]
```

1. **Semaine 1 - 2** :
   - [ ] Publier le repo public GitHub avec badge, doc illustrée et protocole [`AGENTS.md`](file:///c:/Dev/SteamWorks%20Express%20for%20Godot%204/AGENTS.md).
   - [ ] Soumettre à la **Godot Asset Library**.
   - [ ] Lancer la page Itch.io en "Prix libre / Gratuit".
2. **Semaine 3 - 6** :
   - [ ] Partager une vidéo démo / GIF percutant sur Twitter (`#godotengine`, `#gamedev`), Reddit (`r/godot`), et Discord Godot francophone/anglophone.
   - [ ] Intégrer les retours des 50 premiers utilisateurs.
   - [ ] Prendre 1 à 2 missions pilotes d'intégration pour tester notre offre de service.
3. **Semaine 7 - 12** :
   - [ ] Finaliser l'architecture multijoueur `SteamMultiplayerPeer` pour la **v2.0 PRO**.
   - [ ] Lancer la précommande / sortie de la v2.0 PRO à **39.99 $**.
