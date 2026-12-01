# MétéoFlash ☀️

Petite app météo Flutter, volontairement simple et très commentée, pour l'atelier
**« Flutter, un code, six plateformes »**. Elle affiche la température de villes
tunisiennes grâce à l'API gratuite [Open-Meteo](https://open-meteo.com) (sans clé),
permet d'ouvrir le détail d'une ville, de marquer des favoris et d'ajouter une ville
par son nom.

- Material 3, Dart 3 (null safety)
- Packages : `http` et `provider` uniquement (+ `flutter_lints` en dev)
- Navigation : `Navigator.push` / `pop` · État : `setState` + `Provider`/`ChangeNotifier`

---

## 1. Prérequis

| Outil | Vérification |
|---|---|
| Flutter stable récent (Dart ≥ 3.5) | `flutter --version` |
| Android Studio + un émulateur (ou un téléphone en mode développeur) | `flutter emulators` |
| Xcode (macOS uniquement, pour iOS / macOS) | `xcodebuild -version` |
| Diagnostic général | `flutter doctor` |

Si `flutter` n'est pas dans le PATH (exemple d'installation dans `~/development/flutter`) :

```bash
export PATH="$HOME/development/flutter/bin:$PATH"   # à ajouter dans ~/.bashrc
```

---

## 2. Installation et lancement rapide

Le dossier contient déjà `lib/`, `test/`, `pubspec.yaml` et `analysis_options.yaml`.
Il reste à générer les dossiers des plateformes (`android/`, `ios/`, `web/`…).

```bash
cd /home/hedi/Desktop/Flutter_Workshop/meteo_flash

# 1) (Re)générer les dossiers de plateformes SANS écraser lib/ ni test/
#    (déjà fait dans ce dépôt ; utile si un dossier android/, ios/… manque)
flutter create --project-name meteo_flash --org com.atelier .

# 2) Récupérer les dépendances
flutter pub get

# 3) Vérifier la qualité du code (doit afficher « No issues found! »)
flutter analyze

# 4) Lancer les tests (tout doit être au vert)
flutter test

# 5) Lancer l'app
flutter devices                 # liste les appareils disponibles
flutter emulators --launch <id> # démarre un émulateur Android
flutter run                     # ou : flutter run -d chrome / linux / macos / windows
```

> ⚠️ `flutter create .` **ne remplace pas** `test/widget_test.dart` s'il existe déjà
> (c'est pour ça qu'il est livré avant). Si `lib/main.dart` venait à être remplacé par
> l'app compteur, restaurez-le depuis ce dépôt.

> ℹ️ Depuis Flutter 3.47, `package:flutter/material.dart` est marqué « déprécié » au profit
> du package `material_ui`. Comme la spécification n'autorise que `http` et `provider`,
> le projet garde `material.dart` et `analysis_options.yaml` masque l'info
> `deprecated_member_use`. Retirez cette ligne pour voir toutes les dépréciations.

Pendant `flutter run` : **r** = hot reload, **R** = hot restart, **q** = quitter.

---

## 3. Configuration des plateformes (à faire APRÈS `flutter create .`)

### Android — permission Internet (obligatoire en release)

Dans `android/app/src/main/AndroidManifest.xml`, juste avant `<application` :

```xml
<uses-permission android:name="android.permission.INTERNET"/>
```

### macOS — accès réseau client

Dans `macos/Runner/DebugProfile.entitlements` **et** `macos/Runner/Release.entitlements` :

```xml
<key>com.apple.security.network.client</key>
<true/>
```

### iOS et Web

Rien à faire : l'API est en HTTPS et Open-Meteo accepte les appels depuis le navigateur.

### Linux / Windows

Rien à faire. Sous Linux, il faut les outils de compilation desktop :
`clang cmake ninja pkg-config gtk3` (voir `flutter doctor`).

---

## 4. Arborescence

```
lib/
├── main.dart                  # main → runApp → MeteoApp (MaterialApp) + ChangeNotifierProvider
├── theme.dart                 # couleurs des maquettes (bleuFlutter, orangeSoleil…) + ThemeData
├── models/
│   ├── ville.dart             # classe Ville (nom, lat, lon, pays?) + villesDeDepart
│   ├── meteo.dart             # Meteo, Prevision, fromJson, descriptionMeteo, iconeMeteo
│   └── favoris.dart           # Favoris extends ChangeNotifier (villes, contient, basculer)
├── services/
│   └── meteo_service.dart     # fetchTemp() (diapo 11), fetchMeteo(), chercherVille()
├── screens/
│   ├── accueil_page.dart      # « Mes villes » : ListView + FAB
│   └── detail_page.dart       # « ← Tunis » : initState, Timer, dispose, RefreshIndicator
└── widgets/
    ├── carte_ville.dart       # StatelessWidget : une ligne de la liste (diapos 06 et 08)
    ├── ligne_ville.dart       # StatefulWidget : FutureBuilder autour de CarteVille
    ├── carte_meteo.dart       # bloc « 24° » : Container > Column > [Text, Row, Text]
    ├── ligne_prevision.dart   # « Mar ☀ 25° / 16° »
    ├── bouton_favori.dart     # étoile reliée à Favoris (watch / read)
    └── dialogue_ajout.dart    # AlertDialog « Nom de la ville »
test/
└── widget_test.dart           # Meteo.fromJson, Favoris, CarteVille (sans réseau)
```

---

## 5. Correspondance diapos ↔ code

Les numéros sont ceux affichés en bas à droite des diapos (« 05 / 16 »…).
Chaque fichier commence par un commentaire `// Diapo NN · …`.

| Diapo | Notion | Où dans le code |
|---|---|---|
| 01 · Titre | Maquette de l'écran détail (bleu, 24°, prévisions) | `screens/detail_page.dart`, `widgets/carte_meteo.dart`, `widgets/ligne_prevision.dart` |
| 05 · Dart | `var`/`final`, `String?` + `??`, `Future` + `async`/`await` | `models/ville.dart` (`pays`), `widgets/carte_meteo.dart` (`pays ?? 'Inconnu'`), `services/meteo_service.dart` |
| 06 · Widgets | `CarteVille` (Stateless), étoile `bool actif` + `setState` | `widgets/carte_ville.dart`, `widgets/bouton_favori.dart`, `screens/detail_page.dart` |
| 07 · Mise en page | Container, Column, Row, Expanded, Padding | `widgets/carte_meteo.dart`, `widgets/ligne_prevision.dart`, `widgets/carte_ville.dart` |
| 08 · Anatomie | Scaffold, AppBar « Mes villes », ListView, ListTile, FAB | `screens/accueil_page.dart`, `widgets/carte_ville.dart` |
| 09 · Cycle de vie | `initState` → `chargerMeteo()`, `dispose` → `timer.cancel()` | `screens/detail_page.dart`, `widgets/ligne_ville.dart` |
| 10 · Navigation | `Navigator.push(… DetailPage(ville: …))` / `pop` | `screens/accueil_page.dart` (`ouvrirDetail`), `screens/detail_page.dart` |
| 11 · Données distantes | `fetchTemp`, `http.get`, `jsonDecode`, `FutureBuilder` (`snap`) | `services/meteo_service.dart`, `widgets/ligne_ville.dart`, `screens/detail_page.dart` |
| 12 · Gestion d'état | `Favoris` ChangeNotifier, `context.watch<Favoris>().villes` | `models/favoris.dart`, `main.dart`, `screens/accueil_page.dart`, `widgets/bouton_favori.dart` |
| 13 · En pratique | `main()` → `runApp()` → `MaterialApp` → `AccueilPage`, `MeteoApp` | `main.dart` |

---

## 6. Étapes de live coding

Chaque étape compile et tourne. Les commentaires `// ÉTAPE n` du code renvoient ici.
Le guide détaillé (avec le code de chaque étape et des captures) est
`../MeteoFlash_Guide_Atelier.pdf`.

| Étape | Diapos | On code… | À l'écran |
|---|---|---|---|
| 0 | 13 | `flutter create meteo_flash`, `flutter pub add http provider`, permission INTERNET | L'app compteur |
| 1 | 06 · 07 · 08 · 13 | `main.dart` (`MeteoApp`), `theme.dart`, `AccueilPage` + `CarteVille` en dur | « Mes villes » ; changer `bleuFlutter` + **r** |
| 2 | 05 | `Ville`, `Meteo`, `Prevision`, `fromJson` + tests | `flutter test` au vert |
| 3 | 09 · 11 | `fetchTemp` puis `fetchMeteo`, `LigneVille` + `FutureBuilder` | Les vraies températures |
| 4 | 06 · 07 · 10 | `DetailPage`, `Navigator.push`, `CarteMeteo` | Navigation aller / retour |
| 5 | 07 · 09 | `LignePrevision`, `RefreshIndicator`, `Timer` + `dispose` | Prévisions, tirer pour rafraîchir |
| 6 | 06 · 12 | `BoutonFavori` en `setState`, puis `Favoris` + Provider | L'étoile synchronisée sur les 2 écrans |
| 7 | 06 · 10 · 11 | FAB, `DialogueAjout`, `chercherVille` | Ajouter « Paris » ; « Ville introuvable » |

---

## 7. Commandes utiles

| Commande | Rôle |
|---|---|
| `flutter pub get` | Installer les dépendances |
| `flutter analyze` | Analyse statique (objectif : 0 problème) |
| `flutter test` | Lancer les tests |
| `flutter run` | Lancer sur l'appareil par défaut |
| `flutter run -d chrome` | Lancer dans le navigateur |
| `flutter run -d linux` | Lancer en desktop Linux |
| `dart format lib test` | Formater le code |
| `flutter clean` | Nettoyer les fichiers de build |
| `flutter build apk --release` | APK Android |
| `flutter build web` | Version web (dossier `build/web`) |

---

## 8. API utilisée

- Prévisions : `https://api.open-meteo.com/v1/forecast?latitude=36.81&longitude=10.18&current=temperature_2m,apparent_temperature,weather_code,wind_speed_10m&daily=weather_code,temperature_2m_max,temperature_2m_min&timezone=auto&forecast_days=4`
- Géocodage : `https://geocoding-api.open-meteo.com/v1/search?name=Paris&count=1&language=fr&format=json`

---

## 9. Exercices (hors périmètre)

- Sauvegarder les favoris sur le disque (`shared_preferences`)
- Géolocaliser l'utilisateur
- Ajouter un mode sombre
- Supprimer une ville par glissement (`Dismissible`)
- Passer la navigation à `go_router`
