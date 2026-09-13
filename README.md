# Brick Breaker — BlackBerry KEY2 port

A port of **Brick Breaker Q25** (`com.autumn.brickbreaker`, by *autumn*, built for
the Zinwa Q25) to the **BlackBerry KEY2** (`athena`) running LineageOS 22.2.

Ported with the original author's permission. Repo is private for now.

## Downloads

| Build | For | Release |
|---|---|---|
| **KEY2** | BlackBerry KEY2 (athena) | [v1.2-key2](../../releases/tag/v1.2-key2) |
| **Classic** | Zinwa Q25, unmodified | [v1.2-classic](../../releases/tag/v1.2-classic) |

Both install as `com.autumn.brickbreaker` — only one can be on a device at a time.
Debug-signed; sideload with `adb install -r <apk>` or a file manager (unknown
sources). Installing over a differently-signed copy needs an uninstall first,
which clears saved progress.

The Q25 and the KEY2 both have a physical QWERTY, but the KEY2's keyboard is also a
capacitive touchpad and it exposes **no D-pad / arrow keycodes**. This port remaps
the controls onto what the KEY2 actually delivers, and nothing in the game logic,
levels, or assets is otherwise changed.

## Controls on the KEY2

| Action | Input |
|---|---|
| Move paddle | Swipe left/right across the physical keyboard (**one finger**), or hold `Q`/`A` / `P`/`L` |
| Launch ball / confirm | `Space`, `Enter`, **or double-tap the keyboard** |
| Pause / resume | `B` |
| Mute | `H` |
| Menu up/down · grid nav | `W`/`S`, letter keys, or keyboard swipe |
| Back / cancel | gesture Back |

## What changed (vs. the original APK)

All edits are in the decoded smali under [`apktool_out/`](apktool_out/); see
[`PATCH_NOTES.md`](PATCH_NOTES.md) for the line-level detail. Summary:

- **`i/d` (game view)** – `requestPointerCapture()` on focus so a single-finger
  keyboard swipe drives the paddle via `onCapturedPointerEvent` with clean
  relative deltas; paddle move is applied **directly** (1:1, with a small tunable
  glide) instead of the Q25 trackball velocity accumulator; double-tap on the
  keyboard pad = launch/confirm; vertical finger motion ignored; 2-finger
  `ACTION_SCROLL` kept as a fallback.
- **`MainActivity`** – immersive full-screen so the playfield isn't clipped by the
  gesture nav bar.
- `versionName` `1.2` → `1.2-key2` (`versionCode` 5).

Two tuning knobs live as commented constants in
`apktool_out/smali/i/d.smali` → `onCapturedPointerEvent`: **direct gain** (`0.8f`)
and **glide gain** (`3.0f`).

## Build

```bash
./build.sh          # -> dist/BrickBreakerKEY2.apk  (debug-signed)
```

Needs `apktool`, an Android SDK `build-tools` (`zipalign`, `apksigner`) and
`keytool`. Point `ANDROID_BUILD_TOOLS` / `BBKEY2_KEYSTORE` at your own if the
defaults don't match. Install with `adb install -r dist/BrickBreakerKEY2.apk`
(the debug-signed build won't upgrade a differently-signed copy in place —
`adb uninstall com.autumn.brickbreaker` first, which clears saved progress).

## Repo layout

```
apktool_out/            decoded + patched smali tree (the actual source you edit)
base/                   original unmodified BrickBreakerQ25 v3.1 APK
dist/                   built KEY2 APK
inputlogger/            throwaway diagnostic app used to map KEY2 input events
PORT_PLAN.md            plan + phase results
PORT_ANALYSIS_APK.md    reverse-engineering notes on the game's input model
PORT_ANALYSIS_ROM.md    KEY2 / LineageOS input-stack analysis
PATCH_NOTES.md          line-level description of every change
```

## Credits

- **autumn** — original *Brick Breaker Q25*.
- KEY2 port — [@nozerorma](https://github.com/nozerorma).
