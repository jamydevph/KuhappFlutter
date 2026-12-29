# Kuhapp

Every guest's photos and videos, in one event gallery.

A host creates an event and shares its QR code or join code. Every guest who joins adds their photos and videos to one shared gallery that updates as they upload.

> **Status:** in development. The project foundation is in place; the features below are planned.

## Planned features

- Create an event with a QR code and a join code
- Join by scanning the QR code or typing the code
- Upload photos and videos at their original quality
- A shared gallery that updates live
- Only the uploader or the host can delete an upload
- Events expire and clean themselves up

## Tech stack

Flutter · Dart · Riverpod · go_router · Firebase Auth · Cloud Firestore · Cloud Storage · Cloud Functions (TypeScript)

## Architecture

MVVM with folders by feature: View → ViewModel → Repository → Service.

```
kuhappflutter/lib/
├── core/       services, models, errors, router, theme, preferences, shared widgets
├── features/   auth, events, join, media, gallery, settings
│               each with views, viewmodels and data
└── debug/      development-only pages
```

## Run it

```bash
cd kuhappflutter
flutter pub get
flutter run
```

Android 8.0 or later. iOS 15 or later is planned.
