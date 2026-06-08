#!/usr/bin/env bash
set -euo pipefail

# Sign Android APK with keystore
# Usage: ./sign-android.sh <apk-path>

APK_PATH="${1:?Usage: sign-android.sh <apk-path>}"
KEYSTORE_PATH="${ANDROID_KEYSTORE_PATH:-android/release.keystore}"
KEY_ALIAS="${ANDROID_KEY_ALIAS:-release}"
OUTPUT_PATH="${APK_PATH%.apk}-signed.apk"

# Verify keystore exists
if [ ! -f "$KEYSTORE_PATH" ]; then
  echo "❌ Keystore not found at $KEYSTORE_PATH"
  exit 1
fi

echo "Signing APK..."

# Align
zipalign -v -p 4 "$APK_PATH" "${APK_PATH%.apk}-aligned.apk"

# Sign
apksigner sign \
  --ks "$KEYSTORE_PATH" \
  --ks-key-alias "$KEY_ALIAS" \
  --ks-pass "env:ANDROID_KEYSTORE_PASS" \
  --out "$OUTPUT_PATH" \
  "${APK_PATH%.apk}-aligned.apk"

# Verify
apksigner verify "$OUTPUT_PATH"

echo "✅ Signed APK: $OUTPUT_PATH"
