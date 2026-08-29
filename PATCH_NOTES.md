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

### 6. Home / menu screen re-laid-out for the tall display
Direct edits to the virtual-720 layout constants in **both** the renderer
(`n/a.j`) and the matching touch hit-tests (`i/d.onTouchEvent`), so draw and
touch stay in the same coordinate space (an earlier canvas-transform attempt
moved the visuals but not the hit regions — tapping "Customize" fired
"Leaderboards"). Changes, MENU screen only:
- button block base `330f` -> `450f` (`n/a.j` v27, `i/d.onTouchEvent` v5 in the
  `:cond_1c` branch) — the 5 buttons now sit centred on the screen.
- title top `66f` -> `145f` (`n/a.j` v16) — logo drops so the gap to the buttons
  is ~2x what it was.
- OPTIONS gear and skull icons: were at virtual (664,664)/(56,664); now drawn at
  screen px `(width-90, height-90)` / `(90, height-90)` i.e. the actual bottom
  corners. Hit-tests recomputed to the same corners (`cy_virtual =
  720*height/width - 60`) with a bigger radius (`4800` vs `1936`).

### 7. Title art: "Q25" -> "KEY2"
`assets/sprites/title.png` — the yellow "Q25" badge is masked out and "KEY2" drawn
in its place using the bundled `RETROTECH.ttf`, same yellow + black outline.
Leaderboards are untouched (same package, same upload path, same device id).

### 7. In-game HUD labels + pause-menu fix
- The `n/a.j` button-base change (#6) was leaking into the OPTIONS/PAUSE list
  (shared register `v27`), shifting the pause menu down out of alignment with its
  touch zones and over the help legend. Fixed: `v27` stays `330`, the `450`
  override is now applied only on the MENU branch (after the `if-ne v12, v4`).
- HUD side panel: `background_hud.png` bakes its 4 boxes at fixed 720-tall
  positions and `surfaceChanged` stretched it to the KEY2's full height, so the
  boxes drifted off the SCORE/AMMO/LIVES/HISCORE text. Forced the **procedural**
  panel path (`i/d.surfaceChanged`, `goto :cond_2` past the bitmap branch) — it
  draws the 4 boxes scaled by `f303c`, matching the text, so each box wraps one
  item. Label font `32f` -> `26f` to fit the narrower boxes.

## Known rough edges
- MENU touch: the LEADERBOARDS row has a small active band near its top rather
  than its whole height (the game's button rect is drawn asymmetrically around
  the row centre and the hit band doesn't fully cover it after the re-layout).
  Keyboard nav (W/S + Space) is unaffected.

## Not done yet / possible follow-ups
- Menu still sits slightly above centre (pushing it lower reintroduces a letterbox
  strip above the grid background). Tune `q0`'s shift, or enlarge the menu bg
  bitmap in `surfaceChanged`.
- On-device fine-tuning of the paddle gains and the menu zoom/shift.
