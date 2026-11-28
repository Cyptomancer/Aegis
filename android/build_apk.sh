#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
ANDROID_DIR="$ROOT_DIR/android"
ASSETS_WWW="$ANDROID_DIR/app/src/main/assets/www"

echo "[1/3] Building AegisTrace WebView dashboard bundle..."
cd "$ROOT_DIR"
npm install
npm run build

echo "[2/3] Syncing Vite dist/ into Android assets/www/..."
rm -rf "$ASSETS_WWW"
mkdir -p "$ASSETS_WWW"
cp -R "$ROOT_DIR/dist/"* "$ASSETS_WWW/"

echo "[3/3] Compiling installable Android APK..."
cd "$ANDROID_DIR"
gradle assembleDebug

echo "Done! Installable APK generated at:"
echo "  $ANDROID_DIR/app/build/outputs/apk/debug/app-debug.apk"