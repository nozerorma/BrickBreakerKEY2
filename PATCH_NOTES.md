# BrickBreakerKEY2 — Phase B patch notes

Source: `apktool_out/` (smali). Build: `apktool b apktool_out -o build_bb.apk`
then zipalign + apksigner (debug key) → `BrickBreakerKEY2.apk`.
Debug-signed, so it will not upgrade the original in place — `adb uninstall
com.autumn.brickbreaker` first (loses saved progress).

## Changes (all in `smali/i/d.smali` and `smali/com/autumn/brickbreaker/MainActivity.smali`)

### 1. Single-finger keyboard swipe → paddle (pointer capture)
`i/d`: new `onWindowFocusChanged(Z)` calls `requestPointerCapture()` on focus
gain. This makes the KEY2 capacitive keyboard deliver clean relative-pointer
`MotionEvent`s to `onCapturedPointerEvent` for a **one-finger** swipe (no need
for two fingers), with no inertia / phantom-scroll.

### 2. `onCapturedPointerEvent` rewritten (KEY2 keyboard pad → paddle)
Was: `i(getAxisValue(0), getAxisValue(1))` — absolute X/Y, fed the decaying
velocity accumulator (huge overshoot) and moved the paddle from vertical motion.
Now, in GAME:
- reads `AXIS_RELATIVE_X` (27) only — vertical finger motion ignored;
- **direct 1:1 move** `l/g.l(relX * 0.8f)` under the game lock → immediate, no
  rebound. `0.8f` (`const v4, 0x3f4ccccd`) = `# direct gain (tune)`, positive =
  correct direction;
- **plus a little glide** `q += relX * 3.0f` (`const/high16 v5, 0x40400000`) =
  `# glide gain (tune)` so the paddle carries slightly after the finger lifts
  ("más suelto"). Set to `0` to kill glide entirely.
- **double-tap** (two `ACTION_DOWN` within 300 ms) → `k()` = launch ball /
  confirm. GAME only. Uses new field `i/d.ka:J`.
- Non-GAME screens still route to `i(relX, 0)` for menu navigation.

### 3. `i(FF)V` GAME branch gain — left at original `110.0f`
Only the 2-finger `ACTION_SCROLL` fallback reaches this now (pointer capture
pre-empts it), so it keeps the original feel the user liked.

### 4. `onGenericMotionEvent` ACTION_SCROLL branch (2-finger fallback)
- removed the `if (hscroll == 0) hscroll = vscroll` line so a **vertical**
  2-finger scroll no longer moves the paddle;
- negated hscroll so swipe direction matches paddle direction.
Only matters if pointer capture is unavailable.

### 5. Immersive full-screen (`MainActivity`)
New `o()` helper sets `decorView.setSystemUiVisibility(0x1706)` (IMMERSIVE_STICKY
| HIDE_NAVIGATION | FULLSCREEN | LAYOUT_* ); called from `onCreate` and
`onWindowFocusChanged(true)`. Fixes the playfield bottom being clipped by the
gesture nav bar.
**If this misbehaves** (focus fights / shade sticking), revert: delete the
`invoke o()` call in `onCreate`, the `o()` method, and the `onWindowFocusChanged`
override in MainActivity, then rebuild.

## Not done yet
- Double-tap-to-launch on the keyboard pad (optional; `k()` from a debounced
  double ACTION_DOWN in `onCapturedPointerEvent` when ball phase == SERVE).
- Menu dead-space at top on the 3:2 screen (cosmetic; layout constants in `n/a`).
- On-device gain tuning (Phase D) — expect to adjust the `-2.5f` in change #2.
