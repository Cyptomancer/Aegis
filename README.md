# AegisTrace Android APK Build Guide

### Quick Note

Download beta release for now it has all necessary build files granted you have the 
needed build utils.

---


This folder contains the complete Gradle & Kotlin Android project wrapping the AegisTrace encrypted forensic dashboard inside a hardened offline Android WebView (`WebViewAssetLoader` + `@JavascriptInterface`).

## Prerequisites
- JDK 17
- Android SDK 35 (or Android Studio Ladybug+)
- Gradle 8.x

## Build & Install APK
1. Build the React WebView bundle (`npm run build`) and copy `dist/` into `android/app/src/main/assets/www/`.
2. Run `gradle assembleDebug` inside `android/` (or run `./android/build_apk.sh` from the repo root).
3. Install via `adb install android/app/build/outputs/apk/debug/app-debug.apk`.
