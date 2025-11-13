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

Container orchestrator hints:
- A `.container.config.json` file is provided in this folder to explicitly set:
  - working_directory: `Android-mobile/flutter_frontend`
  - init/start commands (non-interactive, CI-friendly)
- For executors that require a script entrypoint, use `container_start.sh` (also in this folder). It force-cds into this directory before running `flutter pub get` and `flutter build apk --debug`.

If your automation uses a generic "start" step, point it at the commands above or invoke:
```
bash Android-mobile/flutter_frontend/container_start.sh
```
Make sure the process starts in this directory to avoid chdir failures.
