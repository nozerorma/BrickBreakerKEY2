#!/usr/bin/env bash
# Hand-built APK, no Gradle. Needs Android SDK build-tools 35 + a platform android.jar.
set -euo pipefail
cd "$(dirname "$0")"

SDK="${ANDROID_SDK_ROOT:-$HOME/Android/Sdk}"
BT="$SDK/build-tools/35.0.0"          # d8 in 34.0.0 NPEs here; 35 works
PLAT="$SDK/platforms/android-34/android.jar"
KS="$HOME/.android/debug.keystore"

rm -rf build && mkdir -p build/gen build/obj build/apk

# 1. link resources (manifest only) + generate R.java
"$BT/aapt2" link \
  -o build/apk/base.apk \
  -I "$PLAT" \
  --manifest AndroidManifest.xml \
  --java build/gen \
  --min-sdk-version 26 --target-sdk-version 34

# 2. compile java
javac -source 8 -target 8 -nowarn -classpath "$PLAT" \
  -d build/obj $(find src build/gen -name '*.java')

# 3. dex  (needs build-tools 35 d8 + --lib)
"$BT/d8" --min-api 26 --lib "$PLAT" --output build/apk \
  $(find build/obj -name '*.class')

# 4. drop classes.dex into the apk
( cd build/apk && zip -q base.apk classes.dex )

# 5. align + sign (v2/v3)
"$BT/zipalign" -f -p 4 build/apk/base.apk build/aligned.apk
"$BT/apksigner" sign --ks "$KS" --ks-pass pass:android --key-pass pass:android \
  --out InputLogger.apk build/aligned.apk
"$BT/apksigner" verify InputLogger.apk && echo "built: $(pwd)/InputLogger.apk"
