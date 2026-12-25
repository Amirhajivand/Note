# ROSE NOTE

Offline-first Persian Android note-taking and work organizer built with Flutter.

## What's included in this starter release

- Persian-first Material 3 interface and RTL layout.
- Local SQLite database; no account or internet connection required.
- Preloaded work categories: AI, prompt writing, sales, warehouse, business, ideas, personal, learning and general.
- Create, edit, pin, archive and delete notes.
- Notes can contain ordered text and image blocks (book-like layout); image files are copied into app-private storage.
- Search across note titles and text blocks.
- Monthly calendar and task list by day.
- Local scheduled task reminders and Android notification permission request.
- Import PDFs from device storage, keep a private app copy and open them in the built-in PDF viewer.
- Light/dark/system appearance and customizable accent color.
- GitHub Actions workflow for analysis, tests and release APK artifact.

## Important scope notes

This is the first functional source release, not a claim that every advanced feature is finished. The calendar currently uses the Gregorian month grid. Persian/Jalali calendar conversion, OCR for scanned PDFs, full-text indexing/search inside PDFs, rich text styling (bold/heading/table), cloud sync and backup/restore are not yet implemented. PDF files can be opened and read using the Android PDF renderer; selectable text and search depend on the PDF viewer and are not promised by this release. Notification delivery and reboot behavior must be verified on a physical Android device because Android manufacturers apply different battery policies.

## Build APK using GitHub (no local Flutter installation required)

1. Create a new empty repository on GitHub (for example `rose-note`).
2. Extract this ZIP on your computer.
3. Upload the **contents** of the `rose_note` folder to the repository root. Do not upload the outer ZIP as a single file.
4. Commit to `main` (or `master`).
5. Open the repository's **Actions** tab and select **Build Android APK**. The workflow also runs automatically after a push to the default branch.
6. Open the completed workflow run, scroll to **Artifacts**, and download `rose-note-release-apk`.
7. Extract the artifact ZIP; it contains `app-release.apk`. Transfer it to the Android phone and install it. If Android asks, allow installation from that source.

The workflow generates the standard Android platform folder during CI, applies the app label and notification permissions, runs `flutter analyze` and `flutter test`, then builds the release APK.

## Build locally (optional)

Install the current stable Flutter SDK and Java 17, then from the repository root run:

```bash
flutter create --platforms=android --org com.rose --project-name rose_note .
python3 scripts/configure_android.py
flutter pub get
flutter analyze
flutter test
flutter build apk --release
```

APK output: `build/app/outputs/flutter-apk/app-release.apk`.

## Data location

The database and imported media are stored in the app's private application documents directory. Uninstalling the app or clearing its storage can delete this data. Until backup/restore is added, periodically use Android device backup or copy data through a future in-app export feature; do not treat uninstall as a safe data migration.

## Project layout

```text
lib/
  data/       SQLite database and schema
  models/     Note, category and task models
  screens/    Notes, editor, calendar, PDF library and settings
  services/   File storage, notifications and preferences
.github/workflows/build-apk.yml
scripts/configure_android.py
test/
```

## Quality checks

The repository includes automated model tests and CI static analysis. A successful CI run verifies dependency resolution, static analysis, unit tests and APK compilation. It does **not** replace installation and manual testing on a real phone. See [docs/QA_CHECKLIST.md](docs/QA_CHECKLIST.md).

## License

MIT. See [LICENSE](LICENSE).
