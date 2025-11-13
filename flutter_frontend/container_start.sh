#!/usr/bin/env bash
set -euo pipefail

# Force correct working directory even if orchestrator ignores config
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

export CI=${CI:-true}

echo "[container_start] Working directory: $(pwd)"
echo "[container_start] Flutter version:"
flutter --version || true

echo "[container_start] Flutter doctor (brief):"
flutter doctor -v || true

echo "[container_start] Running flutter pub get..."
flutter pub get

# Build a debug APK to validate Android tooling works in CI/container
echo "[container_start] Building debug APK..."
flutter build apk --debug

echo "[container_start] Build complete."
