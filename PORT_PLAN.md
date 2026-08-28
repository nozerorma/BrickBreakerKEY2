# BrickBreakerQ25 → BlackBerry KEY2 (athena) port plan

Based on `PORT_ANALYSIS_APK.md` (game input model) and `PORT_ANALYSIS_ROM.md`
(KEY2 / LineageOS 22.2 input stack).

## Headline conclusion

The game is **very close to playable on the KEY2 with zero code changes.** The
Q25 and the KEY2 both expose a physical QWERTY as a `SOURCE_KEYBOARD` device, and
the game's key handling already falls back to **letter unicode chars** (`q/a/x`
left, `p/l` right, `w/s` grid, `h` mute) plus `SPACE`/`ENTER` for confirm and
`B` for pause — all of which the KEY2 `stmpe` keyboard emits. The capacitive
swipe layer produces `ACTION_SCROLL` `MotionEvent`s that the game's existing
`onGenericMotionEvent` branch already routes to the paddle.

What does **not** exist on the KEY2 built-in keyboard: any `DPAD`/arrow keycode,
any numeric keycode `1`–`9`, any hardware `BACK`. `BACK` comes from the
on-screen nav bar; the game's `j()` accelerating-DPAD paddle channel simply goes
unused (no loss — the hold-to-move + scroll channels remain).

## Control mapping (KEY2)

| Game action | Q25 trigger | KEY2 trigger | Works as-is? |
|---|---|---|---|
| Paddle LEFT (A1) | DPAD_LEFT / `Q A X` / trackball | hold `Q`, `A` or `X`; 2-finger keyboard swipe left (`ACTION_SCROLL`) | ✅ (swipe path inferred — verify) |
| Paddle RIGHT (A2) | DPAD_RIGHT / `P L` | hold `P` or `L`; swipe right | ✅ |
| Launch ball (A3) | CENTER / SPACE / ENTER / tap | `SPACE` or `ENTER`; screen tap | ✅ |
| Confirm / select (A4) | CENTER / SPACE / ENTER / tap | `SPACE` / `ENTER`; tap | ✅ |
| Back / cancel (A5) | `BACK` | on-screen nav-bar Back | ✅ only if nav bar visible → may want a key remap |
| Pause (A6) | `BACK` / `B` / top-right corner tap | `B`; corner tap | ✅ |
| Resume (A7) | `B` / `BACK` / menu | `B`; menu confirm | ✅ |
| Menu cursor up/down (A8/A9) | DPAD U/D / `Q A X`·`P L` | letters; vertical keyboard swipe | ✅ |
| LEVELS grid up/down ±7 (A11) | DPAD U/D / `w s` | `W`, `S` | ✅ |
| LEVELS / value left-right (A10/A12) | DPAD L/R / `a q`·`l p` | letters | ✅ |
| CUSTOMIZE row switch (A13) | DPAD U/D / `w s` / CENTER | `W`/`S`; `SPACE` toggles | ✅ |
| Leaderboard scroll (A14) | drag / scroll | 2-finger keyboard swipe; screen drag | ✅ |
| Mute (A15) | `H` | `H` | ✅ |
| Sensitivity cycle (A16) | L/R on item | letters on item | ✅ |
| Username entry (A17/A18) | letters / DEL / ENTER / BACK | letters ✅, `DEL` ✅, `ENTER` ✅, cancel via nav-bar Back | ✅ |

Only genuinely unavailable: the `j()` accelerating discrete-DPAD move (needs
`KEYCODE_DPAD_LEFT/RIGHT`). Not worth re-creating.

## Key technical facts to carry forward

- KEY2 keyboard device name: `stmpe` (or `stmpe_azerty` / `stmpe_qwertz`),
  `SOURCE_KEYBOARD`. Letter keycodes are normal `KEYCODE_A..Z`; `ALT`+letter
  gives punctuation/digits but the raw `keyCode` stays the letter + `META_ALT_ON`.
- Capacitive keyboard is a **separate** InputDevice `touch_keypad`,
  `touch.deviceType = touchPad`, `orientationAware = 1`, source
  `SOURCE_MOUSE`/`SOURCE_TOUCHPAD`. 2-finger drag → `ACTION_SCROLL`
  (`AXIS_VSCROLL`/`AXIS_HSCROLL`); 1-finger → cursor/hover. It does **not**
  synthesize key events. `MotionEvent` shapes are AOSP-standard for SDK 35 and
  are **inferred** — must be confirmed on device.
- Game's `onGenericMotionEvent` already handles `ACTION_SCROLL` axis 0x0a/0x09
  → `i(dx,dy)`; in GAME that feeds the inertial paddle accumulator `q`. If the
  KEY2 swipe instead only produces hover/pointer moves, add an
  `ACTION_HOVER_MOVE` branch or enable `View.requestPointerCapture()` so the
  already-present (currently dead) `onCapturedPointerEvent` → `i()` path fires.
- Screen: 1080×1620, density 420 (`≈411×617 dp`), portrait native, on-screen nav
  bar. Game virtual space is 720 wide, `scale = min(w,h)/720 = 1.5`. Paddle
  clamp `[36,482]`/720 is aspect-independent. The 3:2 screen is **shorter** than
  the Q25's ~2:1, so vertical playfield is tighter — verify HUD/brick layout
  isn't cramped.
- In-game sensitivity setting already exists (OPTIONS item 1 / PAUSE item 2,
  `trackpad_sensitivity` pref, default 12, multipliers `[1.5,2,2.5,3,4]`) — this
  is the user-facing knob for swipe-to-paddle gain.
- Capacitive keyboard can be disabled system-wide:
  `persist.vendor.touchkeypad.disabled=1`.

## Tools

| Tool | Needed for | Status |
|---|---|---|
| apktool, baksmali/smali | decode / smali patch / rebuild | ✅ installed |
| apksigner, zipalign | re-sign modified APK | ✅ installed (`~/.android/debug.keystore` exists) |
| adb, fastboot, scrcpy | install + on-device logging + mirrored playtest | ✅ installed |
| brotli, sdat2img, debugfs, 7z | ROM extraction | ✅ done (ROM already extracted to `rom_athena/`) |
| **jadx** | **only Phase E** (source reconstruction) | ❌ **install if we go there:** `sudo apt install jadx` or GitHub release |

Nothing needs installing for Phases A–D.

## Phase A results (on-device, KEY2 bbf100 / Android 15, `InputLogger.apk`)

Raw log: `inputlogger/keylog-phaseA.txt`. Device runs **gesture nav** and
**Key2Toolbox** (manages the nav bar).

### Keyboard — works as-is for the port

| Key | keycode | device | delivered as | game effect |
|---|---|---|---|---|
| A / Q | 29 / 45 | `stmpe_keypad` `SOURCE_KEYBOARD` | uni `a`/`q` | `d()` → paddle **LEFT** ✅ |
| P / L | 44 / 40 | `stmpe_keypad` | uni `p`/`l` | `d()` → paddle **RIGHT** ✅ |
| W / S | 51 / 47 | `stmpe_keypad` | uni `w`/`s` | menu / grid up-down ✅ |
| B | 30 | `stmpe_keypad` | — | pause / resume ✅ |
| H | 36 | `stmpe_keypad` | — | mute ✅ |
| SPACE | 62 | `stmpe_keypad` | — | launch / confirm ✅ |
| ENTER | 66 | `Virtual` (dev -1) | — | launch / confirm ✅ |
| DEL | 67 | `stmpe_keypad` | — | username backspace ✅ |
| ALT + letter | letter keycode + `META_ALT_ON` (0x12), uni = digit | `stmpe_keypad` | e.g. Alt+W → `1` | digits register for username ✅ |
| BACK | 4 | `Virtual` / gesture | — | back / cancel ✅ |

**Not usable:** the **Speed/convenience key** → device `nav_key`, emits only
`KEYCODE_UNKNOWN` (0) — swallowed by the system, no use to the game. Not needed
(SPACE/ENTER cover confirm). No `DPAD`/arrow keycodes from anything (expected) —
so BrickBreaker's `j()` accel channel and DPAD menu-nav stay dead, but the letter
fallbacks cover every action.

### Capacitive keyboard swipe — confirmed, but needs rework

- **2-finger swipe → `MotionEvent.ACTION_SCROLL`** reaches `onGenericMotionEvent`
  (attributed to dev `stmpe_keypad` / `SOURCE_MOUSE`), i.e. BrickBreaker's
  existing `i(hs*12, -vs*12)` path **does fire**. Also a parallel
  `ACTION_HOVER_MOVE` stream on dev `touch_keypad` (`SOURCE_TOUCHPAD`) that the
  game ignores.
- **Problems with using the scroll path directly:**
  1. **Gain ~20–50× too high.** `HSCROLL`/`VSCROLL` reach ±6; game does
     `q += sensMult(≈2) × (hs×12) × 110` per event at ~60 Hz → paddle teleports.
  2. **Vertical swipes also move the paddle sideways** — `onGenericMotionEvent`
     does `if (hs == 0) hs = vs;` then feeds `i(hs, …)`, and `i()`'s GAME branch
     only reads the first arg. A vertical flick = full-speed horizontal paddle.
  3. **Phantom scroll at rest** — fingers merely touching the keys emit small
     `ACTION_SCROLL` events → paddle drift.
  4. **Post-lift inertia** — HSCROLL keeps decaying for ~0.5 s after finger-up.
- **`requestPointerCapture()` + `onCapturedPointerEvent` is far cleaner:** tested
  live — gives `AXIS_RELATIVE_X/Y` deltas (±5–19 per event during a swipe, `0` at
  rest, **no inertia, no phantom events**) plus absolute pad X (`axis0`, saw
  360–880; full pad is wider) and Y (`axis1`, ~150–430). BrickBreaker already
  routes `onCapturedPointerEvent` → `i(axisValue(0), axisValue(1))`; it is just
  never enabled and the gain is wrong.

### Phase B decision (was "scope set by Phase A")

Patch `i/d.smali`:

1. **Enable pointer capture in GAME.** Call `requestPointerCapture()` from
   `onWindowFocusChanged(true)` / `surfaceCreated` (view must be focused +
   attached). Release is automatic on focus loss.
2. **`onCapturedPointerEvent`: pass X only** — `i(getAxisValue(AXIS_RELATIVE_X), 0f)`
   — so vertical finger drift doesn't drive the paddle. (Keep Y for menu screens
   if desired — `i()` already branches on screen.)
3. **Cut the paddle gain.** In `i()`'s GAME branch replace `* 110.0f` with
   roughly `* 3–6f` (target: ~1000 px pad sweep ≈ 446 virtual paddle units, so
   effective ≈ ×0.45 after the `sensMult` and per-event accumulation/decay —
   tune in Phase D). The in-game sensitivity setting (`trackpad_sensitivity`,
   OPTIONS/PAUSE) then rides on top.
4. **Keep the `ACTION_SCROLL` path as fallback** (capture may be pre-empted by
   Key2Toolbox / gesture monitors) but clamp `hs`/`vs` to ±1 and drop the
   `hs = vs` line so vertical scroll is ignored in GAME.
5. Letter keys A/Q/P/L stay as the digital fallback — already correct.
6. No BACK remap needed (gesture Back delivers `KEYCODE_BACK`).

Everything else in the control map stands. Remaining unknown → Phase A2: aspect
ratio / HUD crowding on the 3:2 screen (needs the actual game running, not the
logger).

## Phased plan

### Phase A — On-device baseline, no code change
1. `adb install BrickBreakerQ25V3.1.apk` on the KEY2.
2. Run with a logger: `adb shell getevent -lp` for device topology, plus
   `adb logcat` while a `KeyEvent`/`MotionEvent`-dumping overlay or
   `dumpsys input` captures what the game's view actually receives. (Or a
   throwaway 30-line test APK that logs `onKeyDown`/`onGenericMotionEvent`.)
3. Verify on the real device:
   - letter keys arrive in `onKeyDown` with expected keycodes and unicode chars;
   - 2-finger keyboard swipe arrives as `ACTION_SCROLL` (or note what it is);
   - `SPACE`/`ENTER`/`B`/`H` behave;
   - playfield aspect is acceptable.
4. Output: a checked table of "works / broken / needs tuning" per action.

### Phase B — Minimal smali patch (scope set by Phase A)
Likely changes, in decreasing probability:
- **Sensitivity default** for KEY2 scroll scale: adjust default in prefs wrapper
  `e/f` or the multiplier arrays in `i/e`.
- **Swipe path fix** *if* the KEY2 swipe isn't `ACTION_SCROLL`: add a hover/
  pointer branch to `onGenericMotionEvent`, or inject
  `requestPointerCapture()` in the `i/d` constructor / `surfaceCreated` and lean
  on `onCapturedPointerEvent`.
- **BACK key** *if* running with nav bar hidden: map a spare key (`0`, `SYM`, or
  `FUNCTION`) into the existing Back branch of `onKeyDown` per screen.
- **Aspect / HUD** fixes if Phase A shows crowding: the layout constants live in
  the renderer `n/a` and `i/d.surfaceChanged`.
All edits are localized to `i/d.smali` (+ maybe `i/e`, `e/f`, `n/a`).

### Phase C — Rebuild + sign
```
apktool b apktool_out -o brickbreaker-key2.apk
zipalign -f 4 brickbreaker-key2.apk brickbreaker-key2-aligned.apk
apksigner sign --ks ~/.android/debug.keystore --ks-pass pass:android \
  --out BrickBreakerKEY2.apk brickbreaker-key2-aligned.apk
```
Package name unchanged (fine for sideload; will not co-exist with a Play copy —
irrelevant here). Optionally bump `versionName`.

### Phase D — Feel iteration on device
Tune, rebuild, reinstall: swipe→paddle gain, dead zone, the `420 u/s`
hold-move constant (game loop `run()`), the `j()` step if we decide to re-add a
discrete move on some key.

### Phase E — (optional) proper source port
Only if Phase D shows the feel needs structural work (e.g. true analog paddle
from absolute finger X on the keyboard touchpad, treating `touch_keypad` as an
absolute pad rather than a scroll source). Then: install `jadx`, decompile to a
Gradle project, port cleanly, rebuild from source. Everything up to Phase D does
not require this.
