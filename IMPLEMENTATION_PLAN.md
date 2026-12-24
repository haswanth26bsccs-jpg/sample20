# SnakeSafe — Implementation Plan

## 1. Goal

**SnakeSafe** (*Identify. Stay Safe. Protect Wildlife.*) is an offline-first Flutter mobile and web application designed to help users respond safely to snake encounters in residential, agricultural, and public spaces.

- **Statement:** Provide a centralized, safety-first tool for snake encounter guidance, medically reviewed snakebite first aid, AI-assisted identification (with strict uncertainty/safety guardrails and labelled demonstration mode), Indian snake species education, authorized rescuer discovery, and private encounter reporting.
- **Outcome:** Users (including unauthenticated guests) can immediately access emergency assistance (`112`) and offline snakebite first aid without login, safely learn about local snake species, locate or store rescue contacts, and log encounter reports—reducing panic, preventing snakebite complications, and protecting wildlife from unnecessary harm.

---

## 2. Navigation & Screens

### Bottom Navigation (5 Tabs)
1. **Home** — Dashboard with prominent emergency action, quick tools, daily safety tip, recent identifications, saved contacts, and offline indicator.
2. **Identify** — Safe image selection/capture workflow (with mandatory safety warning before camera), labelled demonstration identification, and history.
3. **Encyclopedia** — Searchable, filterable offline database of Indian snake species, bookmarks, and wildlife awareness/quiz.
4. **Rescue** — GPS/manual location lookup, rescuer directory (labelled demo + user-added contacts), and local rescue contact tracking.
5. **Profile** — User/guest status, encounter reports, saved contacts, English/Tamil language toggle, theme, privacy, and settings.

### All Screens (One Line Each)
- **SplashScreen**: Branded SnakeSafe launch screen that restores local session and preferences.
- **OnboardingScreen**: Three-step safety-first introduction with Guest or Sign-In entry.
- **LoginScreen**: Local prototype sign-in with email/password validation and password visibility toggle.
- **RegisterScreen**: Local prototype account creation with duplicate-account prevention and salted hash storage.
- **HomeDashboardScreen**: Central hub with immediate Emergency Assistance button, quick actions, safety tips, and recents.
- **IdentifyScreen**: Image picker/camera entry with pre-capture safety warning and labelled demo sample selector.
- **ImagePreviewScreen**: Image validation, preview, replace/remove controls, and cancellable identification submission.
- **IdentificationResultScreen**: Possible species, scientific name, venom class, uncertainty warnings, and emergency/rescuer actions.
- **IdentificationHistoryScreen**: Searchable, date-filterable identification log with individual/bulk deletion.
- **EncyclopediaScreen**: Searchable Indian snake list with habitat, region, and venom filters plus alphabetical sorting.
- **SpeciesDetailScreen**: Verified species profile, distribution, behaviour, safety guidance, references, and bookmark toggle.
- **BookmarksScreen**: Quick access to user-bookmarked snake species and saved educational items.
- **EncounterSafetyScreen**: Offline scenario-based safety checklists (house, garden, children, pets, agricultural land, garage).
- **FirstAidScreen**: Immediate, animation-free WHO/NCDC-referenced snakebite first aid and dangerous-actions warnings.
- **EmergencyAssistanceScreen**: Login-free emergency hub with `112` dialer, hospital map search, emergency SMS/copy template, and saved contacts.
- **RescuerDirectoryScreen**: City/district/organization search, straight-line distance sorting, and labelled demo vs. user-added contacts.
- **RescuerDetailScreen**: Rescuer verification status, call/SMS/navigation actions (disabled for fictional demo records), and local contact log.
- **SavedContactsScreen**: Add, edit, and delete personal emergency and local rescuer contacts.
- **EncounterReportsScreen**: Create, edit, delete, search, filter, and share private local snake encounter reports.
- **EducationScreen**: Ecological role of snakes, misconceptions, prevention tips, and access to the quiz.
- **QuizScreen**: Interactive verified wildlife awareness quiz (never rewards approaching/handling snakes).
- **ProfileScreen**: Account overview, statistics, quick links to reports/bookmarks/history, logout, and account deletion.
- **SettingsScreen**: Light/Dark/System theme, English/Tamil language, image-retention & privacy controls, clear cache, reset demo data.
- **HelpSupportScreen**: FAQs, medical disclaimer, source references, permissions info, and app version (`1.0.0`).

---

## 3. Data Model & Offline-First Persistence

### Storage Strategy
- **Offline-first local persistence** using `shared_preferences` (structured JSON with schema versioning `schemaVersion: 1`) and local app document files (`path_provider` / `dart:io`) for retained identification photos on mobile.
- **Local prototype authentication:** Passwords hashed with per-user random salt using SHA-256 (`crypto`); plaintext passwords are never stored. Clearly labelled as local prototype authentication.
- **Data isolation:** User-created records (`IdentificationRecord`, `EncounterReport`, `EmergencyContact`, `Bookmarks`, `RescueRequest`) are scoped by `userId` (or `guest`), so resetting demonstration data never deletes unrelated user records.

### Core Models
- `UserAccount` / `UserProfile` (`id`, `name`, `email`, `passwordHash`, `salt`, `isGuest`, `createdAt`, `updatedAt`)
- `SnakeSpecies` (`id`, `commonName`, `scientificName`, `regionalNames`, `venomClass`, `description`, `habitat`, `distribution`, `behaviour`, `safetyNotes`, `sources`, `imageAsset`)
- `IdentificationRecord` (`id`, `userId`, `imagePath`, `isDemo`, `demoSampleId`, `status`, `possibleSpeciesId`, `alternativeSpeciesIds`, `confidenceNote`, `userNotes`, `timestamp`)
- `RescuerRecord` (`id`, `name`, `organization`, `city`, `district`, `state`, `phone`, `serviceArea`, `verificationStatus`, `isDemo`, `latitude`, `longitude`, `source`, `lastVerified`)
- `RescueRequest` (`id`, `userId`, `rescuerId`, `locationLabel`, `category`, `description`, `status`, `createdAt`, `updatedAt`)
- `EncounterReport` (`id`, `userId`, `encounterAt`, `approximateLocation`, `category`, `possibleSpecies`, `identificationStatus`, `description`, `rescueAttempted`, `resolution`, `createdAt`, `updatedAt`)
- `EmergencyContact` (`id`, `userId`, `name`, `relationOrRole`, `phone`, `notes`, `createdAt`)
- `UserPreferences` (`themeMode`, `localeCode`, `retainImages`, `onboardingSeen`)

---

## 4. Theme & `Source-Code/lib/` Structure

### Material 3 Theme (Light + Dark)
- **Primary:** `#1B4332` (Deep Forest Green)
- **Secondary:** `#40916C` (Natural Green)
- **Accent:** `#95D5B2` (Soft Leaf Green)
- **Background (Light):** `#F4F7F2` | **Surface (Light):** `#FFFFFF`
- **Primary Text:** `#172B24` | **Secondary Text:** `#64748B`
- **Emergency:** `#DC2626` | **Warning:** `#D97706` | **Info:** `#2563EB`
- **Safety Rule:** Green is never used to imply an encountered snake is safe to touch or approach.

### Folder Structure (`Source-Code/lib/`)
```text
lib/
  main.dart
  app.dart
  core/
    constants/       # App constants, emergency numbers (112), disclaimers, URLs
    l10n/            # Centralized English (en) and Tamil (ta) translation maps
    theme/           # Material 3 light & dark themes, color tokens, typography
    utils/           # Validators, haversine straight-line distance, crypto hash, formatters
  models/            # Immutable data models with JSON serialization
  data/
    bundled/         # Verified Indian snake species (16+), first aid, safety scenarios, quiz, demo data
    repositories/    # Storage abstractions (auth, species, identification, rescue, reports, prefs)
  services/          # Location service, identification service (demo + extensible interface), launcher
  state/             # ChangeNotifier / AppState store with predictable actions
  widgets/           # Reusable cards, safety banners, emergency bar, empty/error states
  screens/
    auth/
    home/
    identification/
    encyclopedia/
    emergency/
    rescue/
    reports/
    education/
    profile/
```

---

## 5. Milestones (M1 – M6)

| Milestone | Scope & Deliverables | Screenshot | Verification |
| :--- | :--- | :--- | :--- |
| **M1** | Scaffold Flutter app in `Source-Code/`, Material 3 light/dark theme, state & persistence layer, Splash, Onboarding, Guest + Local Auth, Bottom Navigation shell | `01-onboarding-home.png` | `flutter analyze`, `flutter test` |
| **M2** | Home Dashboard (with instant Emergency button), Emergency Assistance (`112`, maps, message template), WHO/NCDC Snakebite First Aid, Offline Encounter Safety | `02-emergency-firstaid.png` | `flutter analyze`, `flutter test` |
| **M3** | Image Capture/Upload + pre-camera safety warning, Responsible AI Identification Service (labelled demo mode + unknown/inconclusive handling), Results & History | `03-identify-result.png` | `flutter analyze`, `flutter test` |
| **M4** | Snake Encyclopedia (16 Indian species, search/filter/sort/bookmarks/recents) & Wildlife Awareness + Interactive Quiz | `04-encyclopedia.png` | `flutter analyze`, `flutter test` |
| **M5** | GPS & Manual Location Services, Rescuer Directory (labelled demo + user-added contacts), Rescuer Detail & Local Contact/Request Workflow | `05-rescue-directory.png` | `flutter analyze`, `flutter test` |
| **M6** | Private Encounter Reporting, English & Tamil translations, Accessibility polish, Profile/Settings/Privacy/Demo Reset, Safety-critical & integration tests, APK/AAB build | `06-settings-tamil.png` | `flutter analyze`, `flutter test`, `flutter build apk --release`, `flutter build appbundle --release` |

---

## 6. Risks & Open Questions

1. **Missing `python` and `adb` in current PATH:** `update_changelog.py` cannot be invoked with `python` unless Python is installed (changelog entries can be written directly if Python remains unavailable), and `adb` device testing is unavailable until Android platform-tools are configured.
2. **No live ML model weights or production rescuer API:** Identification uses a clearly labelled demonstration mode with predefined sample photographs and returns honest `Inconclusive / Model Unavailable` results for arbitrary uploads. Rescuer directory marks fictional records as demonstration data with calling disabled.
3. **Tamil medical translations:** Included in the centralized `l10n` architecture and documented as requiring professional medical review prior to public deployment.
