#!/usr/bin/env bash
# Rebuild the KEY2 port from the decoded/patched smali tree in apktool_out/.
# Requires: apktool, an Android SDK build-tools (for zipalign + apksigner), keytool.
set -euo pipefail
cd "$(dirname "$0")"

OUT_UNSIGNED=build/brickbreaker-key2-unsigned.apk
OUT_ALIGNED=build/brickbreaker-key2-aligned.apk
OUT=dist/BrickBreakerKEY2.apk
KS="${BBKEY2_KEYSTORE:-$HOME/.android/debug.keystore}"
KS_PASS="${BBKEY2_KS_PASS:-android}"
KEY_ALIAS="${BBKEY2_KEY_ALIAS:-androiddebugkey}"

# locate build-tools
BT="${ANDROID_BUILD_TOOLS:-}"
if [ -z "$BT" ]; then
  SDK="${ANDROID_SDK_ROOT:-${ANDROID_HOME:-$HOME/Android/Sdk}}"
  BT="$(ls -d "$SDK"/build-tools/* 2>/dev/null | sort -V | tail -1 || true)"
fi
[ -n "$BT" ] && [ -x "$BT/zipalign" ] || { echo "set ANDROID_BUILD_TOOLS to an SDK build-tools dir"; exit 1; }

# debug keystore if none supplied
if [ ! -f "$KS" ]; then
  echo "creating debug keystore at $KS"
  mkdir -p "$(dirname "$KS")"
  keytool -genkeypair -v -keystore "$KS" -storepass "$KS_PASS" -keypass "$KS_PASS" \
    -alias "$KEY_ALIAS" -keyalg RSA -keysize 2048 -validity 10000 \
    -dname "CN=Android Debug,O=Android,C=US"
fi

mkdir -p build dist
apktool b apktool_out -o "$OUT_UNSIGNED"
"$BT/zipalign" -f -p 4 "$OUT_UNSIGNED" "$OUT_ALIGNED"
"$BT/apksigner" sign --ks "$KS" --ks-pass "pass:$KS_PASS" --key-pass "pass:$KS_PASS" \
  --out "$OUT" "$OUT_ALIGNED"
"$BT/apksigner" verify "$OUT" && echo "built: $OUT"
