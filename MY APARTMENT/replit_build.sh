#!/usr/bin/env bash
set -e
echo "Building TurkanaRentals starter..."
export PATH="$PATH:`pwd`/flutter/bin"
echo "Applying gradle workaround..."
echo "android.builder.sdkDownload=false" >> android/gradle.properties || true
if [ -f "./android/gradlew" ]; then chmod +x ./android/gradlew; fi
flutter pub get
flutter build apk --debug || true
flutter build apk --release || true
echo "Build script done. APKs (if built) are in build/app/outputs/flutter-apk/"
