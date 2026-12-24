# SnakeSafe — Snake Identification, Wildlife Rescue & Emergency Assistance

**Tagline:** *Identify. Stay Safe. Protect Wildlife.*  
**Domain:** Pet and Animal Care / Wildlife Safety  
**Version:** `1.0.0`

---

## Overview

SnakeSafe is an offline-first Flutter mobile and web application built to help people respond safely to snake encounters, access medically reviewed snakebite first aid without login, learn about Indian snake species, locate or store authorized wildlife rescue contacts, and record private encounter reports.

---

## Key Features

- **Immediate Emergency Assistance (No Login Required):** Direct `112` national emergency dialer, nearby hospital search via maps, prepared emergency SMS/copy template, and saved personal emergency contacts.
- **Offline Snakebite First Aid:** Structured WHO & NCDC India-referenced DOs and DO NOTs available offline with zero loading delay.
- **Snake Encounter Safety:** Offline scenario checklists (inside house, garden, near children, pets, walking, agricultural land, garage).
- **Responsible Snake Identification:** Pre-camera safety warning, image validation/preview (`ImagePreviewScreen`), cancellable submission, clearly labelled demonstration mode, and honest `Unavailable / Inconclusive` results for arbitrary uploads when no live model is configured.
- **Indian Snake Encyclopedia:** 16 verified Indian snake species (medically significant venomous + commonly encountered non-venomous) with search, venom filtering, sorting, bookmarks, and recently viewed tracking.
- **GPS & Rescuer Discovery:** Foreground-only GPS + manual city/district/state search, straight-line distance calculation, labelled demonstration directory (calling disabled on fictional records), and user-added rescue contacts.
- **Private Encounter Reports & History:** Local CRUD encounter reports with copy/export, plus searchable identification history with image-retention controls.
- **Wildlife Awareness & Quiz:** Ecological education, misconception debunking, and interactive safety quiz.
- **English & Tamil + Material 3 Themes:** Centralized `en`/`ta` translations and Light/Dark/System themes persisted locally.

---

## Architecture (`Source-Code/lib/`)

```text
lib/
  main.dart
  app.dart
  core/
    constants/       # Emergency numbers (112), disclaimers, WHO/112 URLs
    l10n/            # English (en) and Tamil (ta) translation strings
    theme/           # Material 3 light & dark themes
    utils/           # Validators, salted SHA-256 hashing, Haversine straight-line distance
  models/            # UserAccount, SnakeSpecies, IdentificationRecord, RescuerRecord, EncounterReport, etc.
  data/
    bundled/         # Offline species, first aid, safety scenarios, demo rescuers, education/quiz
    repositories/    # Schema-versioned SharedPreferences persistence
  services/          # IdentificationService, LocationService, LauncherService
  state/             # AppState (ChangeNotifier) with per-user data isolation
  widgets/           # EmergencyBar, SafetyBanner
  screens/           # auth, home, identification, encyclopedia, emergency, rescue, reports, education, profile
```

---

## Development & Build Commands

Run all Flutter commands inside `Source-Code/`:

```powershell
cd Source-Code
flutter pub get
flutter analyze --no-fatal-infos
flutter test
flutter run -d chrome --web-port=8080
flutter build apk --release
flutter build appbundle --release
```

---

## Medical Sources & Disclaimers

- **WHO Snakebite Envenoming Treatment Guidelines:** <https://www.who.int/teams/control-of-neglected-tropical-diseases/snakebite-envenoming/treatment>
- **India National Emergency Number (`112`):** <https://112.gov.in/>
- **Disclaimer:** SnakeSafe is an academic prototype for educational and emergency-preparedness purposes only. It is not a medical device and never replaces qualified medical care. Tamil medical translations require professional medical review before public deployment.

---

## Known Limitations (Prototype)

1. **AI Identification:** No live ML model weights or external API keys are bundled; arbitrary user photos return `Unavailable / Inconclusive`, while demonstration samples are clearly labelled.
2. **Rescuer Directory:** Bundled directory records are clearly labelled demonstration entries with calling disabled; users can add their own verified local contacts.
3. **Local Authentication:** Uses salted SHA-256 hashes in `SharedPreferences` as a local prototype without cloud sync.
