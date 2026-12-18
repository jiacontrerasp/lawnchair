#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
cd "$REPO_ROOT"

SQUAD_INSTALLER_URL="${ZYMDEV_SQUAD_INSTALLER_URL:-https://squad.zymdev.com/installer.sh}"
SQUAD_TARGET="${ZYMDEV_SQUAD_TARGET:-antigravity}"

if [[ "${1:-}" == "--sync-skills" || "${1:-}" == "--skills-only" ]]; then
  curl -fsSL "$SQUAD_INSTALLER_URL" | bash -s -- --target "$SQUAD_TARGET" --sync-skills
  exit 0
fi

# Verify Java 21
if ! command -v java >/dev/null 2>&1; then
  echo "❌ Java 21 is required to build Lawnchair." >&2
  exit 1
fi
java -version 2>&1 | head -n 1

# Verify Android SDK
if [ -z "${ANDROID_HOME:-}" ] && [ -z "${ANDROID_SDK_ROOT:-}" ]; then
  echo "⚠️  Warning: ANDROID_HOME / ANDROID_SDK_ROOT is not set. Set it before running Gradle builds."
fi

# Ensure gradlew is executable
if [ -f "./gradlew" ]; then
  chmod +x ./gradlew
fi

# Initialize Git submodules required by Lawnchair / AOSP Launcher3
if git rev-parse --git-dir >/dev/null 2>&1; then
  git submodule update --init --recursive
fi

# Configure local git hooks if present
if [ -d ".githooks" ] && git rev-parse --git-dir >/dev/null 2>&1; then
  git config core.hooksPath .githooks
fi

# Sync zymDev Squad skills
curl -fsSL "$SQUAD_INSTALLER_URL" | bash -s -- --target "$SQUAD_TARGET" --sync-skills
