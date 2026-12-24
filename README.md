# PlantSafePet

A cross-platform Flutter application (**Android** & **Web**) that helps pet owners check whether household and garden plants are **Safe**, **Toxic**, or **Unknown** for **Dogs**, **Cats**, and **Birds**.

## Features Implemented
- **Modern Green-and-White Theme**: Material 3 light & dark themes with responsive bottom navigation.
- **Home Dashboard**: Quick access to **Scan**, **Search**, and **Emergency**, pet selector chips, safety counts, and verified pet-safe picks.
- **Plant Database (36 Plants)**: Models for `Plant`, `PetType`, `ToxicityLevel`, `PetToxicityInfo`, and `EducationArticle` with scientific names, common names, toxic parts, symptoms, and safe alternatives.
- **Pet Selection & Search**: Filter by Dogs, Cats, and/or Birds (persisted locally via `shared_preferences`), search by common or scientific name, and filter by Safe / Toxic / Favorites.
- **Plant Identification (Pl@ntNet API)**: Camera capture & image upload (`image_picker`) connected to the real Pl@ntNet v2 API with confidence scores and strict error/uncertainty handling. Never generates fake results.
- **Toxicity Checker & Plant Details**: Per-pet toxicity badges (`Safe`, `Toxic`, `Unknown`), dangerous plant parts, symptoms, warnings, and pet-safe alternatives. Unknown plants are **never** shown as safe.
- **Emergency & Safety Guide**: Step-by-step response for suspected ingestion, 24/7 poison control numbers, and prompt veterinarian guidance (no unverified home remedies).
- **Additional Features**: Persistent scan history, favorite plants, pet & plant safety educational guides, and Settings (dark mode, API key configuration, data reset).
- **Tests**: Unit tests for database, toxicity service, and Pl@ntNet API parsing plus widget navigation tests.

## Running the App

```powershell
cd Source-Code
flutter pub get
flutter run -d chrome --web-port=8080
```

To pass your **Pl@ntNet API key** at build/run time:

```powershell
flutter run -d chrome --web-port=8080 --dart-define=PLANTNET_API_KEY=YOUR_API_KEY
```

You can also enter your free Pl@ntNet API key (from https://my.plantnet.org) inside the app under **Settings → Pl@ntNet API Configuration**.

## Running Tests & Static Analysis

```powershell
cd Source-Code
flutter analyze
flutter test
```
