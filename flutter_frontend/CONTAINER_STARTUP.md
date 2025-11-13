# Flutter Frontend Container Startup

This repository does not include a Dockerfile or docker-compose by default.
If your CI or container executor runs this app in a container, ensure the working directory is set to:

- Android-mobile/flutter_frontend

Why this matters:
- The Android Gradle project under `android/` expects the Flutter module root to be two levels up from `android/app` (`flutter { source = "../.." }`), which is `Android-mobile/flutter_frontend`.
- Starting the executor in any other directory (e.g., repository root or `Android-mobile/`) can cause a chdir failure when the runner attempts to access files relative to the container root.

Recommended commands to build or start (run inside Android-mobile/flutter_frontend):

- Install deps: `flutter pub get`
- Debug run: `flutter run` (or `flutter run -d <deviceId>`)
- Build debug APK: `flutter build apk --debug`
- Health check: `flutter doctor -v`

If your automation uses a generic "start" step, point it at the commands above. You can also use the optional `.container.config.json` in this folder as a hint for orchestrators that support it.
