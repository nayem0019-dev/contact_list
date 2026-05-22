# Module 8 Assignment — Contact List UI (Flutter)

Implements the Contact List UI using TextFormField, ElevatedButton, ListTile, and Card.
No add/edit/delete functionality — UI only as per assignment requirements.

---

## Quick Start (Windows)

**Double-click `fix_and_run.bat`** — it cleans and runs automatically.

Or manually:
```bash
flutter clean
flutter pub get
flutter run
```

---

## If you get build errors

**Kotlin cache / subtypes.tab error:**
```bash
flutter clean
cd android
gradlew clean
cd ..
flutter pub get
flutter run
```

**Nuclear clean (last resort):**
1. Delete the `build/` folder in File Explorer
2. Delete `C:\Users\YourName\.gradle\caches\`
3. Run `flutter pub get` then `flutter run`

---

## Widgets Used (as required by assignment)

| Widget | Purpose |
|---|---|
| `TextFormField` | Name and phone number input fields |
| `ElevatedButton` | The "Add" button |
| `ListTile` | Each contact row (icon + name + phone + call icon) |
| `Card` | Wraps the form section |
| `ListView.builder` | Scrollable contact list |

## Project Structure

```
contact_list/
├── lib/
│   ├── main.dart
│   ├── models/contact.dart
│   ├── screens/contact_list_screen.dart
│   └── widgets/contact_tile.dart
├── android/
│   ├── app/src/main/
│   │   ├── AndroidManifest.xml      (v2 embedding)
│   │   └── kotlin/.../MainActivity.kt
│   └── gradle.properties            (kotlin.incremental=false)
├── fix_and_run.bat
└── pubspec.yaml
```

## Push to GitHub

```bash
git init
git add .
git commit -m "feat: Module 8 - Contact List UI"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/contact_list.git
git push -u origin main
```
