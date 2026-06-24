# Idiotic Chess

A tiny chess game: **you** play White against the **idiot** — a coward who answers
every move you make with **two random legal moves** of its own. No openings, no
strategy, no mercy. Capture the idiot's king before it blunders into yours.

Cross-platform (Windows / Linux / Android), built with [Flutter](https://flutter.dev).
The whole game — board, rules, move generation, check detection — is pure Dart; there
are no native plugins and the app needs no network access or special permissions.

> This is a VPN-free fork of the "chess" disguise app: same board and engine, with all
> of the VPN machinery (sing-box core, covert knight/rook gestures, profiles screen)
> removed. What's left is just the game.

## How to play

- Tap one of your White pieces, then tap a highlighted square to move.
- Pawns promote to a queen automatically.
- After your move the idiot makes two random legal moves. Take a king to win.
- **New game** resets the board.

## Build from source

Requires [Flutter](https://docs.flutter.dev/get-started/install) (stable channel).

```sh
cd app
flutter pub get
```

### Linux
```sh
flutter build linux --release
# run: build/linux/x64/release/bundle/idioticchess
```

### Windows
```sh
flutter create --platforms=windows .   # generate the windows/ runner once
flutter build windows --release
# run: build\windows\x64\runner\Release\idioticchess.exe
```
CI (`.github/workflows/windows.yml`) does this automatically on a Microsoft-hosted
runner and uploads a portable zip — no local Windows machine needed.

### Android
```sh
flutter build apk --release --split-per-abi   # smaller per-architecture APKs
# or a single universal APK:
flutter build apk --release
```
Output: `app/build/app/outputs/flutter-apk/`.

## Layout

```
app/
  lib/
    main.dart         app entry + MaterialApp
    chess_board.dart  the board widget + full chess engine
  assets/icon/        launcher icon source images
  fonts/              bundled chess-glyph font (DejaVuSans)
  android/  linux/    platform runners (windows/ is generated in CI)
```
