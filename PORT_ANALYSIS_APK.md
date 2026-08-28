# BrickBreakerQ25 V3.1 — Input & Game-State Map (APK analysis)

Package `com.autumn.brickbreaker`. Source of truth for this document is the
decoded smali under `apktool_out/smali/`. **jadx is NOT installed on this machine**
(`command -v jadx` → nothing; only `baksmali` is present), so the entire analysis
below is derived by manual reading of smali. All line numbers refer to
`apktool_out/smali/i/d.smali` unless another file is named.

`MainActivity` only instantiates the custom `SurfaceView` `i/d`
(`AndroidManifest.xml`: `android:screenOrientation="portrait"`,
`configChanges="keyboard|keyboardHidden|navigation|orientation|screenSize"`).
The whole game (input, state machine, render dispatch, game loop thread) lives in
`i/d`. Only permission is `INTERNET` (leaderboard upload). **No `SensorManager`,
no `SensorEvent`, no accelerometer/tilt code anywhere in the APK** (grep of the
whole `smali/` tree is empty). No `requestPointerCapture`/`setPointerCapture`
call exists either (see §6).

---

## 1. Coordinate system & virtual canvas

* `surfaceChanged` (line 4733) and `onTouchEvent` (line 3409-3425) compute
  `scale = min(viewWidthPx, viewHeightPx) / 720f`.
* All game logic works in a **720-wide virtual space**, portrait. Pixel → virtual
  is `coord / scale`.
* Paddle X is clamped to the virtual range **[36 .. 482]** (`LB/d;->h(F,F,F)` =
  clamp), see `onTouchEvent` line 4116/4138/4241 and `l/g` `m(F)` line 1672.
* HUD / “pause” hot corner is virtual `x > 600 && y < 120` (line 4196-4208).

---

## 2. Game-state machine

### 2.1 Screen enum `i/f` (`apktool_out/smali/i/f.smali`)

| ordinal | constant | meaning |
|--:|---|---|
| 0 | `a` = `MENU` | main menu |
| 1 | `b` = `OPTIONS` | options menu (sound / sensitivity / username / back) |
| 2 | `c` = `LEVELS` | level-select grid |
| 3 | `d` = `CUSTOMIZE` | ball-style + background picker |
| 4 | `e` = `LEADERBOARD` | online leaderboard list |
| 5 | `f` = `PAUSE` | in-game pause menu |
| 6 | `g` = `GAME` | actual gameplay |

Current screen = `i/d.m` (`i/e`) field `a`.

### 2.2 In-game ball/round phase enum `l/i` (`apktool_out/smali/l/i.smali`)

| ordinal | constant | meaning |
|--:|---|---|
| 0 | `a` = `TITLE` | attract / not started |
| 1 | `b` = `SERVE` | ball stuck to paddle, waiting for launch |
| 2 | `c` = `PLAYING` | ball in motion |
| 3 | `d` = `LEVEL_CLEAR` | level cleared, transition |
| 4 | `e` = `GAME_OVER` | out of lives |
| 5 | `f` = `PAUSED` | (engine-level paused) |
| 6 | `g` = `WIN` | final level cleared |

Lives with the game engine `l/g` (`i/d.c`), field `b`. Paddle moves
(`l/g.l(F)` delta, `l/g.m(F)` absolute) are only honoured when phase is
`SERVE` or `PLAYING` (`l/g.l` line 1607-1616, `l/g.m` line 1672-1681).

### 2.3 `i/e` state-holder fields (`apktool_out/smali/i/e.smali`)

| field | type | role |
|---|---|---|
| `a` | `i/f` | current screen |
| `b` | int | **menu cursor index** (MENU / OPTIONS / PAUSE / CUSTOMIZE-list / LEADERBOARD) |
| `c` | int | **selected level number** in LEVELS grid (init 1); clamped `[1, numLevels]` |
| `d` | int | CUSTOMIZE sub-focus: `0` = ball-style row, `1` = background row |
| `e` | boolean | **username-editing mode active** (OPTIONS screen text entry) |
| `f` | String | username edit buffer (max 4 chars) |
| `g` | List<String> | menu labels: `["START GAME","LEVEL SELECT","ENDLESS MODE","CUSTOMIZE","LEADERBOARDS"]` |

* `i/e.b(i/f)` (line 440): switch screen and reset `b=0, e=false, d=0`.
* `i/e.c(int dCol, int dRow, int size)` (line 456): move LEVELS grid selection —
  `c = clamp(c + dCol + 7*dRow, 1, size)`. Grid is **7 columns wide**.
* `i/e.e(int dir)` (line 478): move menu cursor `b` with wrap.
  * MENU: cursor cycles the index set returned by `i/e.a()` =
    `[0, 2, 3, 4, g.size()(=5)]` — **note index 1 (“LEVEL SELECT”) is skipped by
    keyboard/relative-motion navigation and is only reachable by touch** (see §5).
    Index `5` (== `g.size()`) is the virtual “OPTIONS” entry.
  * OPTIONS and PAUSE: 4 entries (`0..3`).
  * other screens: no-op.

### 2.4 SharedPreferences (via wrapper `e/f`, field `i/d.a`)

`trackpad_sensitivity` (float, default 12.0), `ball_color` (int 0-7),
`bg_choice` (int 0-5), `username` (string, default `"NOOB"`), `muted` (bool),
`max_level` (int, highest level reached), `upload_pending` (bool). `e/f.e()` =
max unlocked level, `e/f.d()` = best score, `e/f.c()` = device/user id string.

---

## 3. `d(int keyCode, KeyEvent)` static helper — line 591

Returns a **horizontal direction**: `-1` = left, `+1` = right, `0` = not a
direction key. (It is NOT a launch/confirm signal — the task brief’s
“DPAD_CENTER/ENTER → 1” is incorrect; confirm keys are handled inline in
`onKeyDown`, see §4.)

```
keyCode 0x15 (21  KEYCODE_DPAD_LEFT)   -> -1
keyCode 0x1d (29  KEYCODE_A)           -> -1
keyCode 0x2d (45  KEYCODE_X)           -> -1
keyCode 0x16 (22  KEYCODE_DPAD_RIGHT)  -> +1
keyCode 0x28 (40  KEYCODE_L)           -> +1
keyCode 0x2c (44  KEYCODE_P)           -> +1
otherwise: c = Character.toLowerCase((char) event.getUnicodeChar())
    'a' (0x61) -> -1
    'q' (0x71) -> -1
    'l' (0x6c) -> +1
    'p' (0x70) -> +1
    else       ->  0
```

So the left column of a QWERTY phone keyboard (`Q`/`A`, plus `X`) = LEFT and the
right column (`P`/`L`) = RIGHT, in addition to the D-pad. Keycode 29/45 are the
raw scancodes; the letter fallback (`getUnicodeChar`) is what actually fires on
the Zinwa Q25 physical keyboard.

`d()` is called from `onKeyUp` (line 3369), `onKeyDown` MENU/PAUSE fallthrough
(line 3114), and `onKeyDown` GAME (line 3200).

---

## 4. `onKeyDown(int, KeyEvent)` — line 2247

Dispatch is a cascade on `m.a` (current screen). Every branch returns `true` when
it consumes the event, else calls `super.onKeyDown`. Repeated D-pad presses in
menus are rate-limited by a **140 ms debounce** (`const-wide/16 v16, 0x8c`,
compared against `i/d.u = SystemClock.uptimeMillis()`), see e.g. line 2626-2638.

Common key constants used throughout:
`0x04`=4 BACK, `0x17`=23 DPAD_CENTER, `0x3e`=62 SPACE, `0x42`=66 ENTER,
`0x43`=67 DEL, `0x1e`=30 KEYCODE_B, `0x29`=41 KEYCODE_H,
`0x13..0x16`=19-22 DPAD UP/DOWN/LEFT/RIGHT.

### 4.1 OPTIONS **while `m.e == true`** (username entry) — line 2278-2455

| key | action |
|---|---|
| letter/digit (`Character.isLetterOrDigit` on upper-cased unicode char) | append to `m.f` if `length < 4` (line 2296-2345) |
| `0x43` DEL (67) | delete last char of `m.f` (line 2349-2376) |
| `0x17`/`0x3e`/`0x42` (DPAD_CENTER / SPACE / ENTER) | **commit**: pad `m.f` to 4 with `'X'`, upper-case, save to pref `username`; if best score > 0 also call `l()` (queue leaderboard upload); clear `m.e` (line 2378-2450) |
| `0x04` BACK (4) | cancel edit, clear `m.e` (line 2452-2455) |

### 4.2 LEADERBOARD (`i/f.e`) — line 2458-2487

| key | action |
|---|---|
| `0x04` BACK | `m.b(MENU)` — return to main menu (line 2481-2486) |
| `0x17`/`0x3e`/`0x42` CENTER/SPACE/ENTER | `e()` — reload leaderboard (line 2476-2479) |
| anything else | `super.onKeyDown` |

### 4.3 LEVELS grid (`i/f.c`) — line 2507-2775

`size = l/l.b.size()` (number of classic levels).

| key | action |
|---|---|
| `0x04` BACK | `m.b(MENU)` (line 2768-2775) |
| `0x13` UP (19) | debounce → `m.c(0,-1,size)` (row up) |
| `0x14` DOWN (20) | debounce → `m.c(0,+1,size)` (row down) |
| `0x15` LEFT (21) | debounce → `m.c(-1,0,size)` |
| `0x16` RIGHT (22) | debounce → `m.c(+1,0,size)` |
| `0x17` CENTER / `0x3e` SPACE / `0x42` ENTER | `k()` → start selected level (§4.8) |
| char `w` | `m.c(0,-1,size)` (row up) |
| char `s` | `m.c(0,+1,size)` (row down) |
| char `a` / `q` | `m.c(-1,0,size)` |
| char `l` / `p` | `m.c(+1,0,size)` |
| else | `super` |

### 4.4 CUSTOMIZE (`i/f.d`) — line 2780-2970

| key | action |
|---|---|
| `0x04` BACK | `m.b(MENU)` (line 2963-2970) |
| `0x13` UP | debounce → `m.d = 0` (focus ball row) |
| `0x14` DOWN | debounce → `m.d = 1` (focus background row) |
| `0x15` LEFT | debounce → `a(-1)` (prev value in focused row, §4.9) |
| `0x16` RIGHT | debounce → `a(+1)` (next value) |
| `0x17`/`0x3e`/`0x42` | `k()` (§4.8: toggles `m.d` between 0/1) |
| char `w` | `m.d = 0` |
| char `s` | `m.d = 1` |
| char `a`/`q` | `a(-1)` |
| char `l`/`p` | `a(+1)` |
| else | `super` |

### 4.5 MENU (`i/f.a`) and PAUSE (`i/f.f`) — shared handler, line 2972-3189

(Reached only when screen is not GAME and not one of the screens handled above.)

| key | action |
|---|---|
| `0x13` UP | debounce → `m.e(-1)` (cursor up) |
| `0x14` DOWN | debounce → `m.e(+1)` (cursor down) |
| `0x15` LEFT | debounce → `c(-1)` (§4.10 — adjust value / toggle) |
| `0x16` RIGHT | debounce → `c(+1)` |
| `0x17` CENTER / `0x3e` SPACE / `0x42` ENTER | `k()` → activate selected item (§4.8) |
| `0x1e` KEYCODE_B (30), **only in PAUSE** | set screen back to `GAME` (resume) (line 3101-3110) |
| `0x04` BACK | `v4.ordinal()` switch (line 3142-3189): `OPTIONS`→`m.b(MENU)`; `LEVELS`→`m.b(MENU)`; `PAUSE`→ screen = `GAME` (resume); anything else → return `false` (event not consumed → Activity handles Back = exit) |
| other keys | `d(keyCode,event)`: `-1` → `m.e(-1)`, `+1` → `m.e(+1)`, `0` → `super` (line 3113-3140). So `Q/A/X` scroll the menu up, `P/L` scroll it down. |

### 4.6 GAME (`i/f.g`) — line 3191-3330

`d(keyCode,event)` is evaluated first (line 3200).

| key | action |
|---|---|
| `0x15` DPAD_LEFT (21) | `j(-1)` — accelerating tap-move left (§4.7) |
| `0x16` DPAD_RIGHT (22) | `j(+1)` — accelerating tap-move right |
| any key where `d()` != 0 (letters `a/q`→-1, `l/p`→+1) | **hold-to-move**: on first press (`getRepeatCount()==0`) take lock `i/d.d` and call `l/g.l(dir * 26.0f)` (instant nudge, line 3216-3225); then set `i/d.y = Long.MAX_VALUE` if dir<0 or `i/d.z = Long.MAX_VALUE` if dir>0 (line 3244-3256). The game loop (§7) then applies continuous velocity while the flag is set. Returns `true`. |
| `0x04` BACK (4) or `0x1e` KEYCODE_B (30) | `f()` → pause (§4.11) (line 3261-3268, 3313-3316) |
| `0x17` CENTER / `0x3e` SPACE / `0x42` ENTER | on first press → `k()` → **launch ball** (or advance from LEVEL_CLEAR/GAME_OVER/WIN) (line 3301-3311) |
| `0x29` KEYCODE_H (41) | `h()` → **toggle mute** (line 3289-3294) |
| else | `super` |

Packed-switch tables (`pswitch_data_0/1/2`, lines 3334-3359) all key on
`0x13..0x17` = DPAD UP/DOWN/LEFT/RIGHT/CENTER.

### 4.7 `j(int dir)` — line 1626 (GAME D-pad move)

Accelerating discrete move used by DPAD_LEFT/RIGHT in gameplay. Tracks time since
last call (`i/d.s`), last direction (`i/d.t`); builds up velocity accumulator
`i/d.q`. Base step `135.0` scaled by the sensitivity multiplier
(`i/e.i` list `[1.5, 2.0, 2.5, 3.0, 4.0]` indexed by `i/e.f(n)`), and by a
time-gap factor clamped to `[0.75, 2.1]`. Faster repeated presses → larger steps.
`i/d.q` is consumed each frame by the game loop.

### 4.8 `k()` — line 1715 (universal “confirm / activate”)

`switch (m.a.ordinal())`:

* **GAME (0-case `pswitch_0`)**: if ball phase is `GAME_OVER` or `WIN` → `m.b(MENU)`.
  Otherwise take lock and `l/g.a()` = **serve/launch the ball**; then, if
  `!l/g.H` (not endless) and `l/g.g` (current level) > saved max, write pref
  `max_level`.
* **OPTIONS (`pswitch_5`)**, cursor `m.b`:
  `0` → `h()` (toggle sound); `1` → `b(+1)` (cycle trackpad sensitivity);
  `2` → set `m.e = true`, `m.f = ""` (begin username entry); `3` → `m.b(MENU)`.
* **LEVELS (`pswitch_4`)**: if `m.c <= e/f.e()` (unlocked) → `g(m.c, false)` start
  that level.
* **CUSTOMIZE (`pswitch_3`)**: `m.d = 1 - m.d` (toggle focused row).
* **LEADERBOARD (`pswitch_2`)**: `e()` (reload).
* **PAUSE (`pswitch_1`)**, cursor `m.b`:
  `0` → screen = `GAME` (resume); `1` → `h()` (mute); `2` → `b(+1)` (sensitivity);
  `3` → `m.b(MENU)` (quit to menu).
* **MENU (`pswitch_6`)**, cursor `m.b`:
  `0` “START GAME” → `g(max(1, unlocked), false)`;
  `1` “LEVEL SELECT” → `m.c = unlocked`, screen = `LEVELS`;
  `2` “ENDLESS MODE” → `g(1, true)`;
  `3` “CUSTOMIZE” → screen = `CUSTOMIZE`;
  `4` “LEADERBOARDS” → `e()`;
  `5` (== `g.size()`) → screen = `OPTIONS`.

### 4.9 `a(int dir)` — line 765 (CUSTOMIZE value change)

If `m.d == 0`: `ball_color = (ball_color + dir + 8) % 8`, `setBallStyle`.
If `m.d == 1`: `bg_choice = (bg_choice + dir + 6) % 6`, `setBgChoice`.
(8 ball skins `ball1.png..ball8.png`; 6 backgrounds `background_playfield[_2..6].png`.)

### 4.10 `c(int dir)` — line 891 (MENU/PAUSE left-right)

Screen-dependent: MENU → nudge cursor `b` between 0 and 1 only; CUSTOMIZE → `a(dir)`;
OPTIONS/PAUSE with cursor==2 → `b(dir)` (sensitivity); otherwise wrap cursor.

### 4.11 `b(int dir)` — line 821 (trackpad sensitivity)

Cycles `i/d.n` through the discrete set `l/e/{... }` mapping
(`i/e.h = [8,12,17,24,32]` → `i/e.i = [1.5,2.0,2.5,3.0,4.0]` multiplier),
persists to pref `trackpad_sensitivity`.

### 4.12 `f()` — line 1140 (request pause)

If ball phase ∈ {`SERVE`,`PLAYING`,`LEVEL_CLEAR`} → `m.b(PAUSE)`.
If phase ∈ {`GAME_OVER`,`WIN`} → `m.b(MENU)`. Otherwise ignored.

### 4.13 `h()` — line 1225: toggle `j/a.b` (`muted`), persist pref `muted`.

### 4.14 `g(int level, boolean endless)` — line 1191

Take lock, `l/g.o(level, endless)` (reset engine: lives = 3, level clamped
`[1, numLevels]`, endless flag `H`), then set screen = `GAME`.

### 4.15 `e()` — line 1011: switch to LEADERBOARD, clear cached rows, kick off
async fetch/upload via `m/c` (network, `i/d.e`). `l()` (line 2057) queues a score
upload when `upload_pending` and `getCanSubmitScores()`.

---

## 5. `onKeyUp(int, KeyEvent)` — line 3362

Only meaningful for the GAME hold-to-move flags:

```
switch (d(keyCode,event)):
   -1 -> i/d.y = 0     (clear "left held")
   +1 -> i/d.z = 0     (clear "right held")
   0  -> super.onKeyUp
```

Nothing else has key-up handling.

---

## 6. Pointer / trackpad / mouse input

### 6.1 `onGenericMotionEvent(MotionEvent)` — line 2162

```
if ((event.getSource() & 0x04) != 0)          // SOURCE_CLASS_TRACKBALL
     i( getX()*10.0 , getY()*10.0 )            // relative trackball delta
else if (getActionMasked() == 8)              // ACTION_SCROLL (mouse wheel / touchpad scroll)
     float h = getAxisValue(0x0a);            // AXIS_HSCROLL
     float v = getAxisValue(0x09);            // AXIS_VSCROLL
     if (h == 0) h = v;
     i( h*12.0 , -v*12.0 )
else super.onGenericMotionEvent
```

### 6.2 `onCapturedPointerEvent(MotionEvent)` — line 2138

```
i( event.getAxisValue(0) , event.getAxisValue(1) )   // AXIS_X, AXIS_Y = relative deltas
return true
```

**Dead in practice**: nothing ever calls `View.requestPointerCapture()` in the
APK, so captured-pointer events are never delivered. The intended device is
one with a **hardware trackpad/optical nav / trackball** (BlackBerry-style, or a
mouse). For the KEY2 the physical capacitive keyboard trackpad by default emits
key events, not `MotionEvent`s, so the relevant path is really §4 (keys). If KEY2
trackpad “cursor mode” or an external mouse is used, `onGenericMotionEvent`
scroll/trackball would feed `i(FF)`.

### 6.3 `i(float dx, float dy)` — line 1257 (relative-motion router)

`switch (m.a.ordinal())`:

| screen | behaviour |
|---|---|
| GAME (6) | `i/d.q += sensMult(n) * dx * 110.0` — feed paddle-velocity accumulator (consumed by loop). Horizontal only. |
| LEVELS (2) | accumulate `p += dx`, `o += dy`; every ±20 units → `m.c(±1,0,size)` / `m.c(0,±1,size)` (grid nav) |
| CUSTOMIZE (3) | every ±20 horizontal → `a(±1)`; every ±20 vertical → `m.d = 0/1` |
| LEADERBOARD (4) | `h += dy * 1.4`, clamped to list length — scroll |
| MENU (0) / OPTIONS (1) / PAUSE (5) | accumulate `o += dy`; every ±20 vertical → `m.e(±1)` (cursor) |

---

## 7. `onTouchEvent(MotionEvent)` — line 3400

`scale = min(w,h)/720`. `vx = getX()/scale`, `vy = getY()/scale`.

### 7.1 GAME (`i/f.g`) — line 4111-4261

| action | condition | effect |
|---|---|---|
| `ACTION_DOWN` | `vx > 600 && vy < 120` | `f()` (pause), set `i/d.A = true` (suppress launch on the matching UP) |
| `ACTION_DOWN` | ball phase ∈ {`SERVE`,`PLAYING`} | `l/g.m(clamp(vx,36,482))` — jump paddle to finger; `A = false` |
| `ACTION_DOWN` | any other phase (`TITLE`/`LEVEL_CLEAR`/`GAME_OVER`/`WIN`) | `k()` (advance) + `A = true` |
| `ACTION_MOVE` | — | `l/g.m(clamp(vx,36,482))` — drag paddle |
| `ACTION_UP` | `!A && (eventTime - downTime) < 180 ms` | `k()` — **tap = launch ball** |

### 7.2 LEADERBOARD (`i/f.e`) — line 3451-3564

| action | effect |
|---|---|
| `ACTION_DOWN` | record `i = vy`, `j = h` (scroll origin), `k = false` |
| `ACTION_MOVE` | if `|vy - i| > 6` → `k = true` (treat as drag); update scroll `h = clamp(j - (vy - i)*…, 0, listLen*46 - 460)` |
| `ACTION_UP` (only if `!k`, i.e. a tap) | `vy > 640` → `m.b(MENU)` (back button area); else `e()` (reload) |

### 7.3 Menu screens — `ACTION_DOWN` only, line 3566-4109

`vx`, `vy` recomputed. `switch (m.a.ordinal())`:

* **MENU (0)** — line 3964:
  * distance² from `(664,664)` ≤ `1936` (44 px) → screen = `OPTIONS` (gear icon, bottom-right).
  * distance² from `(56,664)` ≤ `1936` → set `n/a.v = currentTimeMillis()` (credits / easter-egg timestamp on renderer).
  * else iterate menu items (`m.g`, plus per-item Y bands from `i/e.d(int)` =
    `[[160,454],[160,560],[466,560]]`-style rects) → hit test → `m.b = idx`, `k()`.
    Touch **can** select index 1 “LEVEL SELECT” (unlike keyboard, §2.3).
* **OPTIONS (1) / PAUSE (5)** — generic list at line 3611-3692:
  `count = 4` (or `g.size()+1` for MENU fallthrough); row =
  `floor((vy - (OPTIONS?270:330) + 36) / 72)`; if in range → `m.b = row`, `k()`.
* **LEVELS (2)** — line 3876-3962: 7-column grid, cell size derived from
  `LB/d;->k(numLevels)`, origin ~`(x0, 250)`; `col ∈ [0,7)`, computed
  `level = row*7 + col + 1`; if `1 ≤ level ≤ numLevels` → `m.c = level`; if
  `level ≤ e/f.e()` (unlocked) → `g(level, false)`.
* **CUSTOMIZE (3)** — line 3694-3874: two swatch grids.
  Ball styles: origin `x≈176`, `y≈190`, cell `102 x 92`, 2 columns, indices `0..7`
  → `m.d = 0`, `setBallStyle(i)`.
  Backgrounds: origin `x≈149`, `y≈430`, cell `108/146`, 2 columns, indices `0..5`
  → `m.d = 1`, `setBgChoice(i)`.
  `vy > 660` → `m.b(MENU)` (back).

Return value is always `true` for handled screens; unhandled → `super.onTouchEvent`.

---

## 8. Navigation graph

```
                 (BACK = exit app)
MENU  --cursor 0 "START GAME"----> GAME (level = unlocked, endless=false)
      --cursor 1 "LEVEL SELECT"--> LEVELS            [touch only via keyboard-nav quirk]
      --cursor 2 "ENDLESS MODE"--> GAME (level 1, endless=true)
      --cursor 3 "CUSTOMIZE"-----> CUSTOMIZE
      --cursor 4 "LEADERBOARDS"--> LEADERBOARD
      --cursor 5 / gear icon-----> OPTIONS

LEVELS       --CENTER/ENTER/SPACE/tap on unlocked cell--> GAME (chosen level)
             --BACK--------------------------------------> MENU
CUSTOMIZE    --BACK / tap bottom--------------------------> MENU
LEADERBOARD  --BACK / CENTER-ENTER / tap----------------->  (stays; reload)  ; tap bottom / BACK -> MENU
OPTIONS      --cursor 3 "Back" / BACK-------------------->  MENU
             --cursor 2 "Username"-----------------------> OPTIONS+editing (m.e=true)
OPTIONS+editing --ENTER/SPACE/CENTER (commit) or BACK (cancel)--> OPTIONS

GAME   --BACK or 'B' or tap top-right corner-------------> PAUSE   (if phase SERVE/PLAYING/LEVEL_CLEAR)
       --CENTER/ENTER/SPACE or short tap------------------> launch ball  (phase SERVE)
       --(phase GAME_OVER or WIN) + CENTER/tap------------> MENU
PAUSE  --cursor 0 "Resume" / 'B' / BACK------------------> GAME
       --cursor 1 "Mute"---------------------------------> (toggle, stay)
       --cursor 2 "Sensitivity" (+ LEFT/RIGHT)----------> (adjust, stay)
       --cursor 3 "Main Menu"---------------------------> MENU
```

Level completion is driven by the engine `l/g` (phase → `LEVEL_CLEAR` → next
level, or `WIN`); `k()` in GAME with phase `GAME_OVER`/`WIN` returns to MENU.

---

## 9. `assets/levels.txt` format & parsing

### 9.1 File format (observed)

```
LEVEL 0
..........
..1....1..
....11....
...            (exactly the brick rows for that level)

LEVEL 1
..........
...
```

* A header line beginning with `LEVEL` (case-sensitive, `startsWith("LEVEL")`)
  starts a new level. The number after `LEVEL` is **not parsed** — levels are
  numbered by their order of appearance (1-based at runtime). The sample file’s
  headers are even non-contiguous (`LEVEL 0`, `LEVEL 1`, `LEVEL 3`, …); that text
  is cosmetic.
* Blank lines and lines starting with `#` are ignored
  (`l/j.a`, `apktool_out/smali/l/j.smali` line ~40-70).
* A special line equal to `ENDLESS_ONLY` marks the *current block* as
  endless-only; such blocks are put in `l/l.a` but filtered out of `l/l.b`
  (the “classic” list) — see `i/d` constructor line 466-493
  (`k.b` flag XOR).
* Each level keeps at most **18 rows** (`0x12`, `l/j.a`), each row normalised to
  **10 columns**: right-padded with `.` and truncated to 10
  (`LE/b;->q(str,10,'.')` then `LE/b;->s(str,10)`).

### 9.2 Cell characters (`l/l.b(l/k)`, `apktool_out/smali/l/l.smali` line ~90-150)

Row scan is limited to the first `min(10, line.length)` chars. For column `x`,
row `y` (0-based, in appearance order):

| char | meaning |
|---|---|
| `.` (0x2e) | empty |
| `1`..`9` (0x31–0x39) | brick with **hit-points = digit** → `new l/b(x, y, hp, false)` |
| `X` or `x` (0x58/0x78) | **unbreakable brick** → `new l/b(x, y, 1, true)` |
| any other char | ignored |

(The sample file also uses two-digit-looking pairs like `12`, `31` — these are
just two adjacent single-digit brick cells, since each column is one character.)

### 9.3 Load path (`i/d` constructor, line 360-575)

1. `context.getAssets().open("levels.txt")` → `BufferedReader` (line 384-408).
2. Streamed line-by-line through `l/j` (`Ll/j;->a(Object)`), accumulating
   `ArrayList<String>` rows per block; on each new `LEVEL` header the previous
   block is flushed via `l/l.a(...)` into an `l/k` (`{ rows, endlessOnly }`).
3. `l/l.a` = full ordered list; `l/l.b` = classic-only (endlessOnly filtered out);
   `l/l.c` = runtime `ArrayList` (per-run brick instances, rebuilt by `l/g.k()`).
4. If `l/l.b` is empty → `IllegalArgumentException("levels.txt contains no classic levels")` (line 564-575).
5. Bricks for a level are instantiated lazily by `l/l.b(l/k)` when the engine
   starts that level (`l/g`).

`i/d` constructor also: `setFocusable(true)`, `setFocusableInTouchMode(true)`,
`setDefaultFocusHighlightEnabled(false)`, registers `SurfaceHolder.Callback`.
`surfaceCreated` (line 5217) spawns the `"GameLoop"` `Thread` (`w=true`);
`surfaceDestroyed` (line 5243) sets `w=false` and `join(500)`.

---

## 10. Game loop `run()` — line 4264 (relevant to input)

Fixed-timestep-ish loop while `i/d.w`:

* `dt = clamp(nanoDelta, 0, 0.05)`.
* **Held-key movement**: reads `i/d.y` / `i/d.z` (set to `Long.MAX_VALUE` by
  `onKeyDown` GAME letter keys, cleared by `onKeyUp`). Direction `= (-1 if
  now < y) + (1 if now < z)`. In GAME phase → `l/g.l(dir * 420.0 * dt)`
  (constant 420 virtual-units/s paddle slide while held) (line 4299-4360).
* **Accumulator movement**: consumes `i/d.q` (set by `j()` D-pad taps and by
  `i(FF)` relative motion), applies with exponential decay (`0.055` / `0.022`
  time-constant), zeroes when `|v| < 8`; in GAME phase → `l/g.l(v * dt)`
  (line 4369-4470). `i/d.r` is the residual carried between frames.
* Then `l/g.p(dt)` steps the simulation and `n/a.e(canvas, …)` renders, passing
  `j/a.b` (muted→sound-enabled = `!b`), `username` pref, `ball_color` pref,
  `bg_choice` pref, best score, etc. (line 4546-4677).

So there are **two independent paddle-drive channels** into `l/g.l()`:
(a) constant-velocity while a movement key is physically held (`y`/`z`),
(b) an inertial accumulator `q` fed by D-pad taps (`j()`) and trackpad deltas
(`i()`), decayed each frame. `l/g.m()` (absolute) is only used by touch.

---

## 11. Abstract action table (for KEY2 re-binding)

| # | Abstract action | Screens where it applies | Current triggers |
|--:|---|---|---|
| A1 | **Paddle LEFT** | GAME | DPAD_LEFT (21) *(→ `j()` accel)*; keys `Q`/`A`/`X` (unicode `q`/`a`) *(→ hold-to-move)*; trackpad/scroll left; touch drag |
| A2 | **Paddle RIGHT** | GAME | DPAD_RIGHT (22) *(→ `j()` accel)*; keys `P`/`L` (unicode `p`/`l`) *(→ hold-to-move)*; trackpad/scroll right; touch drag |
| A3 | **Launch / serve ball** | GAME (phase SERVE) | DPAD_CENTER (23), SPACE (62), ENTER (66); short screen tap |
| A4 | **Confirm / select** | MENU, OPTIONS, LEVELS, CUSTOMIZE, PAUSE, LEADERBOARD | DPAD_CENTER (23), SPACE (62), ENTER (66); tap on item |
| A5 | **Back / cancel** | all non-GAME screens; also cancels username edit | BACK (4). From MENU → not consumed (exits app). |
| A6 | **Pause** (GAME → PAUSE) | GAME (phase SERVE/PLAYING/LEVEL_CLEAR) | BACK (4), `B` (30); tap top-right corner (`vx>600 && vy<120`) |
| A7 | **Resume** (PAUSE → GAME) | PAUSE | `B` (30); BACK (4); PAUSE cursor 0 + confirm |
| A8 | **Menu cursor UP** | MENU, OPTIONS, PAUSE | DPAD_UP (19); keys `Q`/`A`/`X` (via `d()`); trackpad up |
| A9 | **Menu cursor DOWN** | MENU, OPTIONS, PAUSE | DPAD_DOWN (20); keys `P`/`L` (via `d()`); trackpad down |
| A10 | **Grid nav LEFT / RIGHT** | LEVELS | DPAD_LEFT/RIGHT (21/22); keys `a`/`q` and `l`/`p`; trackpad X |
| A11 | **Grid nav UP / DOWN (±7)** | LEVELS | DPAD_UP/DOWN (19/20); keys `w` / `s`; trackpad Y |
| A12 | **Value prev / next** | CUSTOMIZE (focused row), OPTIONS/PAUSE “sensitivity” item | DPAD_LEFT/RIGHT (21/22); keys `a`/`q` and `l`/`p`; trackpad X |
| A13 | **Switch focused row** | CUSTOMIZE (ball ⇄ background) | DPAD_UP/DOWN (19/20); keys `w`/`s`; DPAD_CENTER/ENTER/SPACE toggles; trackpad Y |
| A14 | **List scroll** | LEADERBOARD | drag; trackpad/scroll Y |
| A15 | **Toggle mute** | GAME; OPTIONS item 0; PAUSE item 1 | `H` (41) in GAME; menu-confirm on the item |
| A16 | **Cycle trackpad sensitivity** | OPTIONS/PAUSE item “sensitivity” | LEFT/RIGHT on that item, or confirm (`b(+1)`) |
| A17 | **Begin username entry** | OPTIONS item 2 | menu-confirm on the item |
| A18 | **Type initial / DEL / commit** | OPTIONS + editing | letter/digit keys; DEL (67); ENTER/SPACE/CENTER commit; BACK cancel |
| A19 | **Reload leaderboard** | LEADERBOARD | DPAD_CENTER/ENTER/SPACE; tap (not on back area) |
| A20 | **Return to menu from GAME_OVER/WIN** | GAME | DPAD_CENTER/ENTER/SPACE; tap |

**No cheats / level-skip keys exist** — grep confirms the only unusual gameplay
key is `H` (mute). Level “skipping” is only via the LEVELS grid, and only up to
`max_level`. `l/g.H` is the endless flag, not a debug flag; `l/g` field `C`
(=4000) is an endless score/among cap, not a cheat.

### KEY2-specific porting notes

* The KEY2 has a real 4-way **flick trackpad on the keyboard**, but Android
  delivers those as `KEYCODE_DPAD_*` (and only while a modifier/flick-scroll
  gesture is active) — so A1/A2/A8-A13 already work through the existing D-pad
  branches. The `onGenericMotionEvent`/`onCapturedPointerEvent` paths will
  essentially never fire on KEY2 unless an external mouse is attached.
* KEY2 has **no hardware `BACK`/`CENTER`** on the keyboard; those come from the
  on-screen nav bar (BACK) and would need on-screen or remapped equivalents.
  Recommended physical rebind: use the **Speed Key** or a chosen letter for
  A3/A4 (launch/confirm), a letter for A6 (pause), and the on-screen back.
* The left/right **letter** bindings baked into `d()` (`Q A X` / `P L`) map
  cleanly to KEY2’s left- and right-edge keys, so keyboard-only play already
  functions; the main gaps are confirm (A3/A4), pause (A6) and back (A5) if the
  navigation bar is hidden.
* Portrait is forced (`screenOrientation="portrait"`); KEY2 is also a portrait
  device, so the 720-virtual-width layout transfers directly.
