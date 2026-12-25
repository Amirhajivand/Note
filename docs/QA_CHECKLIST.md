# ROSE NOTE - QA plan and test record

## Automated checks configured

- `flutter analyze --no-pub`
- `flutter test --no-pub`
- `flutter build apk --release --no-pub`

These checks run in GitHub Actions. They have not been executed in this packaging environment because the Flutter SDK is not installed here. Do not mark the release as fully verified until the GitHub workflow completes successfully.

## Ten-pass validation plan

1. **Repository and dependency validation** - Flutter project structure, pubspec resolution, Android generation and Java/Gradle compatibility.
2. **Static analysis** - `flutter analyze`; fix every error and review warnings.
3. **Database validation** - first-run schema creation, seeded categories, CRUD, persistence after force-stop/relaunch.
4. **Note lifecycle** - create, edit, pin/unpin, archive/unarchive, delete, empty title validation and long content.
5. **Image blocks** - import multiple images, preserve text/image ordering, reopen editor, missing-file handling and large image behavior.
6. **Search and categories** - title/body search, category filters, custom categories and category deletion fallback.
7. **Calendar and tasks** - create tasks at different times, mark complete, delete, day navigation and date boundaries.
8. **Notifications** - Android 13+ permission, scheduled delivery, timezone, reboot, battery saver and denied permission scenarios.
9. **PDF and UI** - import valid/invalid/large PDFs, Persian and English rendering, RTL, light/dark themes and different screen sizes.
10. **Release APK** - clean release build, install/update, launch, persistence, offline behavior, uninstall/data-loss warning and artifact integrity.

## Manual device test matrix

| Device condition | Expected check |
|---|---|
| Android 10-12 | App installs, database and PDF viewer work |
| Android 13+ | Notification permission is requested and handled |
| Android 14+ | Scheduled reminder is delivered under normal battery settings |
| Small phone | No clipped controls; scrolling works |
| Large phone/tablet | Content remains readable |
| Offline / airplane mode | Notes, categories, tasks and imported PDFs remain usable |
| App force-stop and relaunch | Saved records remain present |

## Current known limitations

- No Jalali calendar conversion yet; calendar uses Gregorian dates.
- No OCR or PDF full-text search/indexing.
- No cloud sync, multi-device sync, export/import backup or encryption password.
- Note blocks currently support plain text and images; advanced rich-text formatting and tables are future work.
- The ten-pass plan is a test protocol, not a completed test report. Complete it on CI and a physical device before production use.
