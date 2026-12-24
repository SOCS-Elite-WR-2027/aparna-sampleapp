# PlantSafePet — Implementation Plan

## Goal
Build **PlantSafePet**, a Flutter application (Android & Web) that helps pet owners quickly check whether household and garden plants are **Safe**, **Toxic**, or **Unknown** for **Dogs**, **Cats**, and **Birds**, identify plants via a real plant identification API (Pl@ntNet), review dangerous plant parts and symptoms, and access verified pet-safe alternatives and emergency veterinary guidance.

## Architecture & Folder Layout (`Source-Code/lib/`)
- `main.dart` — App entry point, Provider/State initialization, theme, and root navigation.
- `theme/app_theme.dart` — Material 3 green-and-white nature-inspired light & dark themes.
- `models/`
  - `pet_type.dart` — `PetType` enum (`dog`, `cat`, `bird`) with labels, icons, and descriptions.
  - `toxicity_level.dart` — `ToxicityLevel` enum (`safe`, `toxic`, `unknown`) with strict non-safe default for unknown plants.
  - `plant.dart` — `Plant`, `PetToxicityInfo`, `Symptom`, and `EducationArticle` models.
  - `scan_record.dart` — `ScanRecord` and `IdentificationResult` models for camera/upload history and API responses.
- `data/`
  - `plant_database.dart` — 36 common household and garden plants with scientific names, common names, dangerous parts, toxicity per pet (dog/cat/bird), symptoms, safe alternatives, and care notes.
  - `education_data.dart` — Pet-safe gardening and plant safety educational articles.
  - `emergency_data.dart` — Emergency response steps, poison control contacts, and safety warnings (no unverified home remedies).
- `services/`
  - `preferences_service.dart` — Local persistence (`shared_preferences`) for selected pets, favorites, scan history, dark mode, and optional API key override.
  - `plant_identification_service.dart` — Real Pl@ntNet HTTP API integration (configurable via `--dart-define=PLANTNET_API_KEY=...` or Settings screen) with strict error/uncertainty handling and zero fake results.
  - `toxicity_service.dart` — Lookup and toxicity evaluation per pet type, defaulting unrecognized plants to `ToxicityLevel.unknown`.
- `screens/`
  - `home_screen.dart` — Welcome header, active pet selector, quick actions (**Scan**, **Search**, **Emergency**), safety summary, and quick pet-safe picks.
  - `search_screen.dart` — Search by common/scientific name, filter by toxicity status for selected pet, and favorites filter.
  - `scan_screen.dart` — Camera capture and image upload (`image_picker`), API identification results with confidence scores, clear error/API-key guidance, and link to toxicity checker.
  - `plant_detail_screen.dart` — Full plant profile: header visual, scientific name, per-pet toxicity cards (Dog, Cat, Bird), dangerous parts, possible symptoms, warnings, favorite toggle, and safe alternatives.
  - `emergency_screen.dart` — Emergency ingestion guide, veterinarian call-to-action, poison control numbers, and verified pet-safe alternatives.
  - `history_screen.dart` — Saved scan history with timestamps, confidence scores, and quick re-check.
  - `education_screen.dart` — Educational articles on keeping homes safe for pets.
  - `settings_screen.dart` — Default pet selection, theme toggle, Pl@ntNet API key configuration, and data management (clear history/favorites).
- `widgets/`
  - `toxicity_badge.dart` — Color-coded Safe / Toxic / Unknown badge.
  - `pet_selector_bar.dart` — Interactive Dogs / Cats / Birds filter chips.
  - `plant_card.dart` — Reusable plant list card with favorite button and pet toxicity indicator.

## Modules (10 Sequential Commits)
1. **Module 1** — Project setup, Material 3 green-and-white theme, responsive navigation, Home screen.
2. **Module 2** — Plant, pet, toxicity, symptom models + 36-plant reliable database.
3. **Module 3** — Pet selection (Dogs/Cats/Birds), saved preferences, search by common & scientific name.
4. **Module 4** — Plant identification (camera/upload + real Pl@ntNet API + error/uncertainty handling).
5. **Module 5** — Toxicity checker service and UI (Safe/Toxic/Unknown per pet, dangerous parts).
6. **Module 6** — Plant details screen (images/visuals, scientific name, toxicity, symptoms, alternatives).
7. **Module 7** — Safety & emergency screen (emergency guide, vet prompt, verified pet-safe alternatives).
8. **Module 8** — Additional features (scan history, favorites, education content, settings).
9. **Module 9** — Testing & error handling (unit tests, widget tests, edge cases, invalid images/API errors).
10. **Module 10** — Finalization (UI polish, README update, full test suite, verification).

## Key Safety Principles
- Unknown plants are **never** displayed as Safe.
- Plant identification **never** returns fake or mock species results.
- Emergency guidance **never** recommends unverified home remedies; always advises contacting a licensed veterinarian promptly.
- All API keys are user-configured via `--dart-define=PLANTNET_API_KEY=...` or in-app Settings (never hardcoded or committed).
