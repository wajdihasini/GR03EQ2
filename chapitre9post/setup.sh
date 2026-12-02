#!/usr/bin/env bash
# Génère les dossiers android/ ios/ web/ ... sans écraser lib/ ni pubspec.yaml
set -e
cd "$(dirname "$0")"
flutter create --project-name posts_mvc .
flutter pub get

# Ajoute la permission INTERNET (nécessaire en release)
MANIFEST=android/app/src/main/AndroidManifest.xml
if ! grep -q "android.permission.INTERNET" "$MANIFEST"; then
  sed -i.bak 's#\(<manifest[^>]*>\)#\1\n    <uses-permission android:name="android.permission.INTERNET"/>#' "$MANIFEST"
  rm -f "$MANIFEST.bak"
fi

echo "Projet prêt. Lancez : flutter run"
