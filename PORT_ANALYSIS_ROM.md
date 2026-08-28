# KEY2 (athena) input analysis — LineageOS 22.2 krab v1.21a

ROM: `lineage-22.2-20260826-UNOFFICIAL-krab-v1.21a-athena`
Extracted to: `apps/q25_brickbreaker/rom_athena/` (`system/` = mounted tree via debugfs, `dump/` = pulled files)

## 0. Blockers / caveats

- **No blockers.** `brotli` present, `sdat2img.py` fetched over network OK, `debugfs` + `7z` used to read the ext4 images read-only. `system.img` (2.7 GB) and `vendor.img` (693 MB) both unpacked.
- The kernel inside `boot.img` is compressed; driver-internal behaviour of the capacitive-keyboard controller is inferred from device-tree strings + the Android `.idc`/`.kl` config, not from disassembling the driver. Points that are inference (not read verbatim from a file) are marked **[inferred]** below.
- This is a **stock LineageOS port**. None of the BlackBerry proprietary input apps (`com.blackberry.keyboard`, hardware-iface service, FxKeyboard, etc.) are present. All keyboard/touchpad behaviour is delivered by the AOSP/Lineage `InputReader` (EventHub) driven purely by the config files below plus the in-kernel drivers.

---

## 1. Device / screen facts

| Fact | Value | Source |
|---|---|---|
| Codename | `athena` (vendor `bbry`, Lineage device `lineage_athena`, buildbot "krab") | `vendor/build.prop`, `system/build.prop` |
| Model | BlackBerry KEY2 | `ro.product.*.model` |
| SoC / board | Qualcomm SDM660 (`ro.board.platform=sdm660`) | `vendor/build.prop` |
| Android | 15 (`ro.build.version.release=15`), Lineage 22.2, `ro.vendor.build.version.sdk=35` | build.prop |
| Density | `ro.sf.lcd_density=420` | `vendor/build.prop` |
| Panel | 1080 × 1620 px, 3:2, ~4.5". Portrait is native orientation. Synaptics / FocalTech DSI panel. **[inferred from known KEY2 hardware + `focaltech,*-resolution` / `synaptics,resolution_x/y` DT keys; no explicit WxH line in build.prop]** | boot.img DT strings |
| Usable dp (portrait) | ≈ 411 dp wide × ≈ 617 dp tall before nav bar (1080/420·160, 1620/420·160) | derived |
| GPU | Adreno 512 (a5xx), `ro.opengles.version=196610` (GLES 3.2) | `vendor/build.prop` |
| Nav | On-screen nav bar (gesture / 3-button overlays present). KEY2 has **no** capacitive nav keys. | `system/product/overlay/NavigationBarMode*` |
| Fingerprint | Goodix, `persist.vendor.fingerprint.type=home`, sensor is under the space bar; exposed as a biometric HAL, **not** as an input/key device. | `vendor/build.prop`, `goodix.fingerprint.rc` |

---

## 2. Input devices as seen by EventHub / `getevent`

The KEY2 has **three** distinct physical input surfaces, each its own kernel input device:

| # | Physical thing | Kernel driver / DT node | Input device name(s) | Android config file |
|---|---|---|---|---|
| A | **Physical QWERTY key matrix** (the actual key switches) | ST Microelectronics STMPE1801 GPIO/keypad expander — `st,stmpe-keypad`, `stmpe_keypad@40` (I²C 0x40) | `stmpe` **or** `stmpe_azerty` **or** `stmpe_qwertz` (name is swapped at boot, see §5) | `/vendor/usr/idc/stmpe_keypad.idc` (+ `_azerty` / `_qwertz`) |
| B | **Capacitive layer under the keys** (swipe-to-scroll / flick-type / cursor) | Synaptics DSX RMI4 touch controller running as a **separate** I²C device dedicated to the keypad — `synaptics,dsx-i2c`, `synaptics_dsx_i2c_keypad@20` (I²C 0x20), own `touchpad-gpio` / `touchpad_int_default` pinctrl, DT `synaptics,input-device-name = "touch_keypad"` | **`touch_keypad`** (fallback name `synaptics_dsx_2`) | `/vendor/usr/idc/touch_keypad.idc` (+ `touch_keypad_pointer.idc`, `synaptics_dsx_2.idc`) |
| C | **Main touchscreen** | FocalTech `focaltech_ts` (`focaltech_touchscreen@38`, I²C 0x38) *and/or* Synaptics DSX main panel (`synaptics_dsx@70`) depending on panel supplier | `fts_input_device_B` / `synaptics_dsx_2` (touchscreen instance) | `/vendor/usr/idc/fts_input_device_B.idc`, `synaptics_dsx_2.idc` |
| — | Side buttons: Vol±, "Home"/Speed key, camera, assist | `gpio-keys` | `gpio-keys` | `/vendor/usr/keylayout/gpio-keys.kl` |

There is a `/sys/devices/keypad/` (STMPE) and a `/sys/devices/touch_keypad/` (capacitive) — two different sysfs roots.

Runtime toggle: `init.target.rc` reacts to `persist.vendor.touchkeypad.disabled` by writing `/sys/devices/touch_keypad/turn_off` (comment says a DeviceSettings QuickSettings tile sets that prop). So the capacitive keyboard can be turned off entirely without affecting the key switches.

---

## 3. Keylayout files — VERBATIM

### `/vendor/usr/keylayout/stmpe.kl`  (QWERTY — device B, key switches)
```
# Copyright (C) 2015 BlackBerry Limited
#
# Blackberry Physical Keyboard
#

key 5     4
key 11    0
key 14    DEL
key 16    Q
key 17    W
key 18    E
key 19    R
key 20    T
key 21    Y
key 22    U
key 23    I
key 24    O
key 25    P
key 28    ENTER
key 30    A
key 31    S
key 32    D
key 33    F
key 34    G
key 35    H
key 36    J
key 37    K
key 38    L
key 42    SHIFT_LEFT
key 44    Z
key 45    X
key 46    C
key 47    V
key 48    B
key 49    N
key 50    M
key 54    SHIFT_RIGHT
key 56    ALT_LEFT
key 57    SPACE
key 100   SYM
key 110   FUNCTION
key 143   WAKEUP
```

Notes on the matrix:
- Linux scancodes are **not** the standard PC set — they are STMPE matrix positions (5, 11, 14, 16–25, 28, 30–38, 42, 44–50, 54, 56, 57, 100, 110, 143).
- `key 5 → "4"` and `key 11 → "0"`: the top-left key emits Android keycode `4` (which is `KEYCODE_4`… but see the KCM: its label is `$`), and `key 11` emits `KEYCODE_0`. These two are the only digit-row keys wired directly; every other digit comes from `ALT` + letter (see KCM).
- `key 100 SYM` = `KEYCODE_SYM` (57), `key 110 FUNCTION` = `KEYCODE_FUNCTION` (119). The "alt" key is `ALT_LEFT` (scancode 56).
- No dedicated `DEL`/backspace scancode other than 14; there is no arrow-key scancode at all — **the physical keyboard emits no DPAD/arrow keycodes**.
- `key 143 WAKEUP` — a key (the tiny "Speed Key"/right-side key routed through STMPE on some units) that wakes the device.

### `/vendor/usr/keylayout/stmpe_azerty.kl`  (VERBATIM)
```
# Copyright (C) 2015 BlackBerry Limited
#
# Blackberry Physical Keyboard
#

key 5     4
key 11    0
key 14    DEL
key 16    A
key 17    Z
key 18    E
key 19    R
key 20    T
key 21    Y
key 22    U
key 23    I
key 24    O
key 25    P
key 28    ENTER
key 30    Q
key 31    S
key 32    D
key 33    F
key 34    G
key 35    H
key 36    J
key 37    K
key 38    L
key 42    SHIFT_LEFT
key 44    W
key 45    X
key 46    C
key 47    V
key 48    B
key 49    N
key 50    M
key 54    SHIFT_RIGHT
key 56    ALT_LEFT
key 57    SPACE
key 100   SYM
key 110   FUNCTION
key 143   WAKEUP
```

### `/vendor/usr/keylayout/stmpe_qwertz.kl`  (VERBATIM)
```
# Copyright (C) 2015 BlackBerry Limited
#
# Blackberry Physical Keyboard
#

key 5     4
key 11    0
key 14    DEL
key 16    Q
key 17    W
key 18    E
key 19    R
key 20    T
key 21    Z
key 22    U
key 23    I
key 24    O
key 25    P
key 28    ENTER
key 30    A
key 31    S
key 32    D
key 33    F
key 34    G
key 35    H
key 36    J
key 37    K
key 38    L
key 42    SHIFT_LEFT
key 44    Y
key 45    X
key 46    C
key 47    V
key 48    B
key 49    N
key 50    M
key 54    SHIFT_RIGHT
key 56    ALT_LEFT
key 57    SPACE
key 100   SYM
key 110   FUNCTION
key 143   WAKEUP
```

### `/vendor/usr/keylayout/synaptics_dsx_2.kl`  (VERBATIM) — touchscreen virtual keys
```
key 158   BACK             VIRTUAL
key 172   HOME             VIRTUAL
key 249   WAKEUP           WAKE
key 580   APP_SWITCH       VIRTUAL
```

### `/vendor/usr/keylayout/fts_input_device_B.kl`  (VERBATIM) — touchscreen virtual keys
```
key 158   BACK             VIRTUAL
key 172   HOME             VIRTUAL
key 249   WAKEUP           WAKE
key 580   APP_SWITCH       VIRTUAL
```
(`VIRTUAL` here just flags them for the soft-key debounce path; on athena there is no capacitive button strip, so in practice these fire only if the panel firmware reports edge-swipe events. Not used by the game.)

### `/vendor/usr/keylayout/gpio-keys.kl`  (VERBATIM, license header trimmed)
```
key 115   VOLUME_UP
key 114   VOLUME_DOWN
key 102   HOME
key 528   FOCUS
key 766   CAMERA
key 550   ASSIST
```
- `key 102 → HOME` (KEYCODE_HOME) is the hardware line often used by the Speed Key / convenience key.
- `key 528 → FOCUS` (camera half-press), `key 766 → CAMERA` (full press), `key 550 → ASSIST` (KEYCODE_ASSIST) — the "Speed Key" is most likely `ASSIST` (550) on this tree. **[inferred — not labelled in the file]**

### `/system/usr/keylayout/Generic.kl`
Stock AOSP generic layout (11 KB, unchanged). Only relevant if an external USB/BT keyboard is attached. Not quoted in full; it contains the standard `key 103 DPAD_UP` / `108 DPAD_DOWN` / `105 DPAD_LEFT` / `106 DPAD_RIGHT` / `232 DPAD_CENTER` mappings — **none of which any KEY2 built-in device emits.**

---

## 4. IDC files — VERBATIM

### `/vendor/usr/idc/stmpe_keypad.idc`
```
# Copyright (c) 2015 by BlackBerry Limited. All Rights Reserved.
# BlackBerry Limited does not grant any rights,
# including the accompanying associated documentation,
# (the Software) for any purpose whatsoever, including without limitation
# any rights to copy, use or distribute the Software. Your rights to use the
# Software shall be only as set forth in any separate license between you and
# BlackBerry Limited.

device.internal = 1

keyboard.builtIn = 1
keyboard.layout = stmpe
keyboard.characterMap = stmpe
keyboard.doNotWakeByDefault = 1
```

### `/vendor/usr/idc/stmpe_azerty_keypad.idc`
```
# Copyright (c) 2015 by BlackBerry Limited. All Rights Reserved.
# BlackBerry Limited does not grant any rights,
# including the accompanying associated documentation,
# (the Software) for any purpose whatsoever, including without limitation
# any rights to copy, use or distribute the Software. Your rights to use the
# Software shall be only as set forth in any separate license between you and
# BlackBerry Limited.

device.internal = 1

keyboard.builtIn = 1
keyboard.layout = stmpe_azerty
keyboard.characterMap = stmpe_azerty
keyboard.doNotWakeByDefault = 1
```

### `/vendor/usr/idc/stmpe_qwertz_keypad.idc`
```
# Copyright (c) 2015 by BlackBerry Limited. All Rights Reserved.
# BlackBerry Limited does not grant any rights,
# including the accompanying associated documentation,
# (the Software) for any purpose whatsoever, including without limitation
# any rights to copy, use or distribute the Software. Your rights to use the
# Software shall be only as set forth in any separate license between you and
# BlackBerry Limited.

device.internal = 1

keyboard.builtIn = 1
keyboard.layout = stmpe_qwertz
keyboard.characterMap = stmpe_qwertz
keyboard.doNotWakeByDefault = 1
```

### `/vendor/usr/idc/touch_keypad.idc`   ← the capacitive keyboard, ACTIVE variant
```
touch.deviceType = touchPad
touch.orientationAware = 1
```

### `/vendor/usr/idc/touch_keypad_pointer.idc`   ← alternate variant (not the default name)
```
touch.deviceType = pointer
touch.orientationAware = 1
```

### `/vendor/usr/idc/synaptics_dsx_2.idc`
```
device.internal = 1
```

### `/vendor/usr/idc/fts_input_device_B.idc`
```
device.internal = 1
```

**Key point:** the capacitive keyboard device is named `touch_keypad`, so `touch_keypad.idc` wins → **`touch.deviceType = touchPad`**. The `pointer` variant file only takes effect if the kernel is told to register the device as `touch_keypad_pointer` (it is not, by default).

---

## 5. Keyboard-layout switch mechanism

`/vendor/bin/init.keypad.sh` (VERBATIM):
```
#!/vendor/bin/sh
# Read keyboard layout type from traceability partition and set keypad name.
# trace_util r 8 returns: "N layout_name" (e.g. "1 qwerty", "3 qwertz")
# Write the number directly to sysfs to switch input device name.

KL=$(/vendor/bin/trace_util r 8 2>/dev/null)
NUM=${KL%% *}
if [ -n "$NUM" ]; then
    echo "$NUM" > /sys/devices/keypad/kl
    setprop ro.hwf.keypadlanguage "$KL"
fi
```
Invoked from `init.target.rc` (`on fs`): `exec - root root -- /vendor/bin/sh /vendor/bin/init.keypad.sh`.

So at boot the STMPE driver's reported input-device **name** is set to `stmpe` / `stmpe_azerty` / `stmpe_qwertz` per the unit's hardware traceability record, and EventHub then picks the matching `.kl` + `.kcm`. `ro.hwf.keypadlanguage` holds e.g. `"1 qwerty"`.

---

## 6. Character maps (.kcm) — QWERTY, VERBATIM

`/vendor/usr/keychars/stmpe.kcm`:
```
# Copyright (C) 2015 BlackBerry Limited

# Blackberry Physical Keyboard

type ALPHA

### ROW 1

key Q {
    label:                              'Q'
    base:                               'q'
    shift, capslock:                    'Q'
    alt, lalt:                          '#'
    sym:                                '~'
}

key W {
    label:                              'W'
    base:                               'w'
    shift, capslock:                    'W'
    alt, lalt:                          '1'
    sym:                                '`'
}

key E {
    label:                              'E'
    base:                               'e'
    shift, capslock:                    'E'
    alt, lalt:                          '2'
    sym:                                '{'
}

key R {
    label:                              'R'
    base:                               'r'
    shift, capslock:                    'R'
    alt, lalt:                          '3'
    sym:                                '}'
}

key T {
    label:                              'T'
    base:                               't'
    shift, capslock:                    'T'
    alt, lalt:                          '('
    sym:                                '['
}

key Y {
    label:                              'Y'
    base:                               'y'
    shift, capslock:                    'Y'
    alt, lalt:                          ')'
    sym:                                ']'
}

key U {
    label:                              'U'
    base:                               'u'
    shift, capslock:                    'U'
    alt, lalt:                          '_'
    sym:                                '<'
}

key I {
    label:                              'I'
    base:                               'i'
    shift, capslock:                    'I'
    alt, lalt:                          '-'
    sym:                                '>'
}

key O {
    label:                              'O'
    base:                               'o'
    shift, capslock:                    'O'
    alt, lalt:                          '+'
    sym:                                '^'
}

key P {
    label:                              'P'
    base:                               'p'
    shift, capslock:                    'P'
    alt, lalt:                          '@'
    sym:                                '%'
}

### ROW 2

key A {
    label:                              'A'
    base:                               'a'
    shift, capslock:                    'A'
    alt, lalt:                          '*'
    sym:                                '='
}

key S {
    label:                              'S'
    base:                               's'
    shift, capslock:                    'S'
    alt, lalt:                          '4'
    sym:                                '÷'
}

key D {
    label:                              'D'
    base:                               'd'
    shift, capslock:                    'D'
    alt, lalt:                          '5'
    sym:                                '±'
}

key F {
    label:                              'F'
    base:                               'f'
    shift, capslock:                    'F'
    alt, lalt:                          '6'
    sym:                                '•'
}

key G {
    label:                              'G'
    base:                               'g'
    shift, capslock:                    'G'
    alt, lalt:                          '/'
    sym:                                '\\'
}

key H {
    label:                              'H'
    base:                               'h'
    shift, capslock:                    'H'
    alt, lalt:                          ':'
    sym:                                '|'
}

key J {
    label:                              'J'
    base:                               'j'
    shift, capslock:                    'J'
    alt, lalt:                          ';'
    sym:                                '&'
}

key K {
    label:                              'K'
    base:                               'k'
    shift, capslock:                    'K'
    alt, lalt:                          '\''
    sym:                                '“'
}

key L {
    label:                              'L'
    base:                               'l'
    shift, capslock:                    'L'
    alt, lalt:                          '\"'
    sym:                                '”'
}

### ROW 3

key Z {
    label:                              'Z'
    base:                               'z'
    shift, capslock:                    'Z'
    alt, lalt:                          '7'
    sym:                                '¥'
}

key X {
    label:                              'X'
    base:                               'x'
    shift, capslock:                    'X'
    alt, lalt:                          '8'
    sym:                                '€'
}

key C {
    label:                              'C'
    base:                               'c'
    shift, capslock:                    'C'
    alt, lalt:                          '9'
    sym:                                '£'
}

key V {
    label:                              'V'
    base:                               'v'
    shift, capslock:                    'V'
    alt, lalt:                          '?'
    sym:                                '¿'
}

key B {
    label:                              'B'
    base:                               'b'
    shift, capslock:                    'B'
    alt, lalt:                          '!'
    sym:                                '¡'
}

key N {
    label:                              'N'
    base:                               'n'
    shift, capslock:                    'N'
    alt, lalt:                          ','
    sym:                                '«'
}

key M {
    label:                              'M'
    base:                               'm'
    shift, capslock:                    'M'
    alt, lalt:                          '.'
    sym:                                '»'
}

key 4 {
    label:                              '$'
    base, capslock:                     '$'
    shift:                              '€' # Euro
    alt, lalt:                          '$'
    sym:                                '$'
    lalt+lshift:                        '' # Special character means this is speaker key
}

### ROW 4

key 0 {
    label:                              '0'
    base:                               '0'
    shift, capslock:                    '0'
    alt, lalt:                          '0'
}

key SPACE {
    label:                              ' '
    base, shift, capslock, alt, lalt:   ' '
}

key ENTER {
    label:                              '\n'
    base:                               '\n'
}
```

Also present (not quoted): `stmpe_azerty.kcm`, `stmpe_qwertz.kcm` (same structure, localized). `/system/usr/keychars/`: only stock `Generic.kcm`, `Virtual.kcm`, and two Google-keyboard vendor kcms.

Practical consequences for the game:
- Digits `1`-`9` and most punctuation are only reachable as **`ALT` + letter** (the framework delivers them via `KeyEvent.getUnicodeChar(metaState)` / `KeyCharacterMap`, but the raw `keyCode` you see in `onKeyDown` is still the **letter** keycode, e.g. `KEYCODE_W`, with `META_ALT_ON` set). There is **no** `KEYCODE_1`…`KEYCODE_9` from the built-in keyboard.
- `KEYCODE_0` (7) is the only real digit keycode; `key 5` yields `KEYCODE_4` (11) whose printable label is `$`.
- Modifiers available as raw keycodes: `SHIFT_LEFT` (59), `SHIFT_RIGHT` (60), `ALT_LEFT` (57), `SYM` (63), `FUNCTION` (119).
- `DEL` (67 = backspace), `ENTER` (66), `SPACE` (62).

---

## 7. How the capacitive keyboard swipe reaches an app

### What the hardware does
Device **B** (`touch_keypad`, Synaptics DSX @ I²C 0x20) is a real capacitive multitouch sensor spanning the whole key field. In RMI4/DSX "TypeB" report mode it emits standard Linux multitouch: `ABS_MT_SLOT` / `ABS_MT_TRACKING_ID` / `ABS_MT_POSITION_X` / `ABS_MT_POSITION_Y` (+ `BTN_TOUCH`). **[inferred from `synaptics,report-type` DT key + DSX driver conventions; not read from the driver binary]** It is a **separate** device from both the key switches (A) and the screen (C).

### What Android does with it
`touch_keypad.idc` sets `touch.deviceType = touchPad`. In `InputReader`'s `TouchInputMapper`, a `touchPad` device that is **not** associated with a display:

1. Is exposed to apps with source **`SOURCE_TOUCHPAD`** (`0x00100008`) and, when it drives the cursor, **`SOURCE_MOUSE`**.
2. Feeds the framework **pointer-gesture** engine (`PointerChoreographer` / legacy `PointerController`):
   - **1 finger drag** → moves the visible mouse cursor; app receives `MotionEvent` `ACTION_HOVER_MOVE` (source `SOURCE_MOUSE`), and `ACTION_DOWN/MOVE/UP` if it taps.
   - **2-finger drag** → **`MotionEvent.ACTION_SCROLL`** with `AXIS_VSCROLL` / `AXIS_HSCROLL` (source `SOURCE_MOUSE` / `SOURCE_CLASS_POINTER`). This is the "swipe the keys to scroll a list" behaviour.
   - **swipe / multi-finger flings** → framework gesture events (`AMOTION_EVENT_ACTION_*` with `classification`), used by the system for navigation; individual apps normally just see the scroll/hover stream.
3. Does **NOT** synthesize `KEYCODE_DPAD_*` or any key events. There is no `.kl` for `touch_keypad` and no userspace translator in this ROM.

`touch.orientationAware = 1` → the X/Y (and scroll axes) are rotated to match the current display rotation.

### If you switch it to the `pointer` variant
`touch_keypad_pointer.idc` (`touch.deviceType = pointer`) makes it a pure trackpad: cursor + `ACTION_SCROLL`, no absolute-touch pass-through at all. Behaviourally close to the default for game purposes.

### Bottom line for control remapping
- **Key presses** (letters, space, sym, shift, enter, del, alt) arrive as ordinary **`KeyEvent`** through `dispatchKeyEvent` / `onKeyDown` / `onKeyUp`, `getDevice().getName()` == `stmpe` (or `_azerty`/`_qwertz`), source `SOURCE_KEYBOARD`. Full-physical keycodes per §3. No arrows, no numbers-as-keycodes.
- **Keyboard capacitive swipes** arrive as **`MotionEvent`** on a *different* InputDevice named **`touch_keypad`**: hover-moves + **`ACTION_SCROLL` (`AXIS_VSCROLL`/`AXIS_HSCROLL`)** for 2-finger, cursor motion for 1-finger. Source is `SOURCE_MOUSE`/`SOURCE_TOUCHPAD`, **not** `SOURCE_TOUCHSCREEN`.
- The main screen touch is the usual `SOURCE_TOUCHSCREEN` `MotionEvent` stream (device `fts_input_device_B` or `synaptics_dsx_2`).
- To distinguish the three at runtime: check `event.getDevice().getName()` and/or `event.getSource()`.
- The capacitive keyboard can be disabled system-wide via `persist.vendor.touchkeypad.disabled=1` (→ `/sys/devices/touch_keypad/turn_off`); a "Keyboard/Touchpad" toggle likely exists in Lineage DeviceSettings.

**Confidence:** device topology, names, `.kl`/`.idc`/`.kcm` contents, and the switch script are read verbatim from the ROM (high confidence). The precise `MotionEvent` shapes produced from a `touchPad`-type device are standard AOSP `InputReader` behaviour for SDK 35 and are **[inferred]** — verify on-device with a `getevent -lp` dump and a `MotionEvent`/`KeyEvent` logger before finalizing the mapping.

---

## 8. Relevant build.prop entries (keyboard / touch / bbry / density)

From `/vendor/build.prop`:
```
ro.product.vendor.brand=BlackBerry
ro.product.vendor.device=athena
ro.product.vendor.model=BlackBerry KEY2
ro.product.vendor.name=bbf100dsglobal
ro.vendor.build.fingerprint=blackberry/bbf100dsglobal/bbf100:8.1.0/OPM1.171019.026/ACQ160:user/release-keys
ro.board.platform=sdm660
ro.sf.lcd_density=420
ro.hardware.fingerprint=goodix
persist.vendor.fingerprint.type=home
persist.sys.bbsys=on
bluetooth.device.default_name=BlackBerry KEY2
ro.hardware.egl=adreno
ro.opengles.version=196610
```
Set at runtime (not in a prop file): `ro.hwf.keypadlanguage` (e.g. `"1 qwerty"`), `persist.vendor.touchkeypad.disabled` (0/1), `vendor.powerhal.init`.

No `ro.*keyboard*`, `qwerty`, `key_swipe`, or `fx.*` properties exist in either build.prop. `ro.vendor.sdk.sensors.gestures=false`.

Device-tree strings in `boot.img` confirming the topology:
```
st,stmpe-keypad / stmpe_keypad@40 / st,keypad-kp-int / st,keypad-reset / keypad-gpio / keypad_int_default
synaptics,dsx-i2c / synaptics_dsx_i2c_keypad@20 / synaptics,input-device-name  =>  touch_keypad
synaptics,cap-button-codes / synaptics,report-type
touchpad-gpio / touchpad_int_default          (pinctrl for the capacitive keypad sensor)
focaltech_touchscreen@38 / synaptics_dsx@70   (main panel)
keyboard-backlight / button-backlight / lcd-backlight   (leds)
"BlackBerry KEY2 (athena)"
```

---

## 9. Files pulled to disk

- `rom_athena/dump/vendor_keylayout/` — all 6 `.kl`
- `rom_athena/dump/vendor_idc/` — all 7 `.idc`
- `rom_athena/dump/vendor_keychars/` — `stmpe.kcm`, `stmpe_azerty.kcm`, `stmpe_qwertz.kcm`
- `rom_athena/dump/init.keypad.sh`, `vendor_build.prop`, `system_build.prop`
- `rom_athena/dump/app/DeviceSettings.apk` (+ extracted; only backlight/timeout/IME prefs, no gesture config)
- `rom_athena/system.img`, `rom_athena/vendor.img` (mountable ext4)
