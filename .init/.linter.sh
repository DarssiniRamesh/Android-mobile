#!/bin/bash
# Ensure we run analyzer from the Flutter project root within the Android-mobile workspace.
# Previous path referenced a non-existent workspace folder and caused chdir failures.
cd /home/kavia/workspace/code-generation/Android-mobile/flutter_frontend || {
  echo "Failed to change directory to Flutter project at Android-mobile/flutter_frontend" >&2
  exit 1
}

# Fetch dependencies to ensure analyzer has all packages available.
flutter pub get

# Analyze the flutter_frontend project
flutter analyze
