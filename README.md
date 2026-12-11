# Paletteer

Live camera color palette studio built with Flutter for designers and creatives.

Point your camera at any object to extract a stabilized hexadecimal color palette in real time, lock swatches, fine-tune colors, export HEX/RGB/HSL or code snippets, and organize palettes offline.

## Repository Structure

```text
paletteer/
└── apps/
    └── mobile/   # Flutter iOS & Android application
```

## Local Development

```bash
cd apps/mobile
flutter pub get
flutter run
```

### Checks

```bash
cd apps/mobile
dart format --output=none --set-exit-if-changed .
flutter analyze
flutter test
```
