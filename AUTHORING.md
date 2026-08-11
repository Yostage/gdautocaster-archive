# GDAutocaster — Config Authoring Guide

A practical reference for writing `.ini` setups for GDAutocaster, distilled from the
[forum thread](https://forums.crateentertainment.com/t/tool-gdautocaster-play-builds-with-ease-autocasting-of-skills-combos-autohiding-of-items-centered-seal-and-more-for-all-games/95616)
and the tool's own source. Defaults below are read from the source, not the forum prose,
so they're authoritative for the build in `src/GDAutocaster.ahk`.

## Version and provenance (read first)

`src/GDAutocaster.ahk` is the **Oct 22, 2025 build** (thread post #830), extracted from the
compiled exe's embedded script resource. Compiled AHK v1 exes carry their source as a
plain-text PE resource; this is a byte-faithful carve with all `#Include`s pre-merged into
one runnable file. Audited: no network code; the only external actions are the opt-in
GDHacker integration and a self-restart for config reload. An older multi-file mirror of the
author's deleted 2022 repo (missing everything in the changelog below) lives at
<https://github.com/ly19811105/GDAutocaster>.

Post-2022 changes (thread post numbers for the announcements):

| Change | Post / date |
|---|---|
| `comment=` in `[general]` (`//` inline comments) | #667, Nov 2022 |
| `[gamepad]` centered casts from a controller button | #674, Nov 2022 |
| `[hold toggles]` section | #693, Jan 2023 |
| `speed_initial` (+`_delay`) in `[hacker]` | #696, Jan 2023 |
| `faster_camera=<number>` keyboard camera speed in `[hacker]` | #729, Jan 2023 |
| `press_duration` in `[general]` | #748, Jul 2023 |
| Modifier symbols (`+` `^` `!` `#`) valid inside cast/hold key lists; instant cursor moves; `cursor_speed` removed from `[fixed clicks]` | #830, Oct 2025 |

Old changelogs in the thread mention `[autocasting]`/`master_toggle` and `[hiding items]`/
`gd_toggle_hide_key` — those are **February 2020** names, superseded long ago. Ignore them.

## Running it

- Install **AutoHotkey v1.1** from <https://www.autohotkey.com/> (v1, not v2).
- Run `src/GDAutocaster.ahk` (the latest Oct 2025 build), or drop a `.ini` onto
  `Run-GDAutocaster.cmd` to skip the file-picker.
- Prefer a binary? Self-compile the `.ahk` with AutoHotkey's `Ahk2Exe`; running as a
  compiled exe also avoids the config-reload "open with" dialog (the tool restarts itself
  via `Run, %A_ScriptFullPath%` on tab-in — from a raw `.ahk` with no file association that
  pops Windows' "how do you want to open this?" dialog; a compiled exe re-launches directly).
- Note: AHK v1 has no `--version`/`--flag` CLI — the first non-`/` argument is taken as the
  script file to run, so a bad flag pops a "script file not found" dialog. Its real switches
  are single-slash (`/ErrorStdOut`); read the version via `A_AhkVersion` from a script.
- GDAutocaster does NOT wrap or inject the game. It's a separate background process that
  watches the focused window (`game_window_id`) and only emits input while Grim Dawn is
  active. Launch order doesn't matter — start either first.
- On launch it shows a file-selection dialog for a `.ini` config (must have the `.ini` extension).
- Skip the dialog with CLI args: `GDAutocaster.exe myconfig.ini [BIT_MASK]`
  - BIT_MASK bit 1 = start with hotkeys suspended; bit 2 = start with autocast-by-toggle on.
    So `3` = both, `2` = autocast on, `0` = neither.
- **Configs hot-reload**: the program restarts itself every time you alt-tab back into the
  game, re-reading the `.ini`. Edit → tab back in → done.
- Hotkeys only fire while the game window is active (`game_window_id`). Everything is inert
  outside the game.
- It logs to `GDAutocaster.log` next to the script.
- Tray icon has suspend/reload controls.

## Core syntax rules

1. **Everything is optional.** Only add the sections and keys you use.
2. **Numbered entries** (`cast1`, `cast2`, … / `combo1`, … / `toggle1`, …) must start at 1 and
   be **consecutive** — the parser stops at the first missing index. Max 20 per section.
3. **Entry format is `trigger:keys`**:
   - `cast1=RButton:7,6` — while holding RMB, press 7 then 6.
   - Multiple triggers that must be held together: `cast4=Shift,A:1`.
   - Output keys may carry modifiers: `+` Shift, `^` Ctrl, `!` Alt, `#` Win
     (`combo6=Tab:+LButton,#^!Z` = Shift+LMB, then Win+Ctrl+Alt+Z). Since the Oct 2025
     build this also works in `[autocast by hold]`/`[autocast by toggle]` lists —
     e.g. `cast1=RButton:+0` spams Shift+0 (Stationary Attack + skill) while holding RMB.
   - Key names are AutoHotkey names: [Key List](https://www.autohotkey.com/docs/KeyList.htm)
     (`LButton`, `RButton`, `Space`, `CapsLock`, `` ` ``, `F1`…, `Numpad0`…, `WheelUp`, …).
4. **Section-wide defaults + per-entry overrides**: a bare key (`delay=200`) applies to every
   entry in the section; a suffixed key (`delay3=500`) overrides it for entry 3. This pattern
   applies to nearly every option (`initial_delay`, `key_native_function`, `double_press`, …).
5. `key_native_function=false` swallows the trigger key's normal function (its keystroke no
   longer reaches the game/OS). Default is `true` (pass-through) everywhere except
   `[autocast by toggle]` triggers. Note: you can't block LMB/RMB's in-game function anyway.
6. `double_press=true` + `double_press_time_gap` (default **250 ms**) makes an entry fire only
   on double-press(-and-hold).
7. Mouse-wheel triggers (`WheelUp`/`WheelDown`) automatically disable spam protection where
   relevant (`[hacker]` toggles).

## Section reference

### `[general]`

| key | default | meaning |
|---|---|---|
| `game_window_id` | `ahk_exe Grim Dawn.exe` | window(s) the tool is active for; comma-separate several (`Grim Dawn,Diablo 3`); plain text matches window title |
| `title_match_mode` | `3` | 1 = title starts with, 2 = contains, 3 = exact ([docs](https://www.autohotkey.com/docs/commands/SetTitleMatchMode.htm)) |
| `suspend_key` / `suspend_keys` | — | toggles all hotkeys on/off (except itself); comma-separate for several |
| `suspend_stops_autocast` | `false` | suspend also pauses running autocast-by-toggle timers (caveat: alt-tabbing while suspended loses the autocast state) |
| `kill_on_exit` | `false` | exit the tool when the game closes |

### `[autocast by toggle]` — timers you toggle on/off; no button held

The only feature that casts with **no input at all** — for Blood of Dreeg-style buffs.
Warning from the author: it keeps firing during cinematics.

```ini
[autocast by toggle]
autocast_on_launch=true

cast1=`:2,4,5
delay1=3000
```

| key | default | meaning |
|---|---|---|
| `castX=toggle:keys` | — | pressing *toggle* starts/stops auto-pressing *keys* |
| `delay` / `delayX` | `100` | ms between press cycles (use the real buff cooldown) |
| `inner_delay` / `inner_delayX` | `0` | ms between the individual keys within one cycle |
| `autocast_on_launch` | `false` | start all toggles ON when the game launches |
| `not_hold_keysX` | — | suppress this autocast while any listed key is held (e.g. `LButton,RButton` — don't interrupt fights; re-add the skill under `[autocast by hold]` instead) |
| `reset_keyX` | — | pressing this key restarts the timer from zero (bind it to the skill's own key: manual cast = timer resync; thread post #209) |
| `alternateX` | `false` | `cast=T:3,4` presses 3, waits `delay`, presses 4, waits, presses 3… instead of both per cycle |
| `key_native_function(X)` | `false` | see syntax rule 5 — note the flipped default in this section |

### `[autocast by hold]` — spam while holding a button

First press is instant. `delay` here = time between **full cycles** of the key list,
`inner_delay` = time between keys inside a cycle.

```ini
[autocast by hold]
cast1=RButton:0,9
delay1=200

cast2=RButton:7,7,7,7
delay2=4000
inner_delay2=200
```

| key | default | meaning |
|---|---|---|
| `castX=held:keys` | — | while *held* is down, cycle through *keys* |
| `delay` / `delayX` | `100` | ms between cycles |
| `initial_delayX` | `0` | ms before spam starts (leave room for combo-press debuffs on the same button) |
| `inner_delay(X)` | `0` | ms between keys within a cycle |
| `time_outX` | `0` (off) | stop the spam after N ms even if still held (post #449: perfect ABB/Lethal-Assault timing) |
| `double_press(X)`, `double_press_time_gapX` | `false` / `250` | activate only on double-press-and-hold |
| `key_native_function(X)` | `true` | see syntax rule 5 |

### `[combo presses]` — one press → a sequence of presses

```ini
[combo presses]
combo1=j:7,3,6
delay1=200
```

| key | default | meaning |
|---|---|---|
| `comboX=trigger:keys` | — | press *trigger* once, *keys* fire in sequence |
| `delay` / `delayX` | `200` | ms between the presses |
| `initial_delay(X)` | `0` | ms before the first press |
| `stop_on_releaseX` | `false` | abort remaining presses when trigger is released |
| `double_press(X)`, `double_press_time_gapX` | `false` / `250` | fire on double-press only |
| `key_native_function(X)` | `true` | see syntax rule 5 |

Uses: all pets/permabuffs on one button, debuff volley before a hold-spam on the same
button (stagger with `initial_delay` ≈ 200 ms per prior press), second-hotbar casting via
`swap,key,swap` (`combo2=h:t,1,2,t`), one-button item drop.

### `[combo holds]` — hold a button → other buttons are held

```ini
[combo holds]
combo1=LButton:7
initial_delay1=150
```

| key | default | meaning |
|---|---|---|
| `comboX=held:keys` | — | while *held* is down, hold *keys* down |
| `initial_delay(X)` | `0` | ms before the hold starts (~150 needed for channeled skills like Aether Ray; 0 fine for Force Move / Stationary Attack) |
| `interrupt_delayX`, `interrupt_durationX` | `0` (off) / `200` | release the held keys for *duration* ms every *delay* ms |
| `double_press(X)`, `double_press_time_gapX` | `false` / `250` | activate on double-press-and-hold |
| `key_native_function(X)` | `true` | see syntax rule 5 |

### `[toggle holds]` — press once to hold, press again to release

```ini
[toggle holds]
toggle1=Q:1
```

Same options as combo holds minus interrupts: `initial_delay(X)`, `double_press(X)`,
`double_press_time_gapX`, `key_native_function(X)`.

### `[center casts]` — cast at your character's feet (Inquisitor Seal)

Blocks mouse input, warps cursor to screen center, presses keys, restores cursor.

```ini
[center casts]
off_center=true

cast1=RButton:7,6
delay1=200
delay_after_cursor1=40
```

| key | default | meaning |
|---|---|---|
| `castX=trigger:keys` | — | combo press with cursor centered |
| `delay(X)` | `200` | ms between key presses |
| `initial_delay(X)` | `0` | ms before starting |
| `delay_after_cursorX` | `10` | ms wait after warping cursor, before pressing — keep minimal |
| `off_center(X)` | `false` | aim slightly off true center so the character doesn't spin randomly (author uses `true`) |
| `center` | auto | manual override `x,y` — only if auto-detection misbehaves |
| `screen_width`, `screen_height` | auto | manual override, same caveat |

### `[hide items]` — auto-hide loot labels while fighting

```ini
[hide items]
hiding_buttons=RButton
ingame_hide_button=Space
hide_duration=3000
```

`ingame_hide_button` must match GD's **Toggle Hide All Items** keybinding. Pressing/holding
any of `hiding_buttons` hides labels for `hide_duration` ms (default 3000), refreshed while
you keep pressing.

### `[camera]` — fast fixed-step manual rotation

```ini
[camera]
angle=60
counter_clockwise=a
clockwise=d
```

`rotation_key` = GD's camera-rotate bind it drives; `delay` (default 40) and `drag_delay`
(0–100, default 0) tune the drag speed.

### `[automatic camera]` — camera follows cursor direction while a key is held

`rotate_left`/`rotate_right` (mandatory: GD's rotate binds), `rotate_key` (mandatory: hold
this to activate, e.g. `LButton`), `initial_delay` (200), `delay` (100, cursor poll rate),
`ignore_area_shape` (`circle`|`rectangle`), `ignore_area_size` (50, % of screen), 
`ignore_segment_angle` (20, dead zone around 12 o'clock).

### `[fixed clicks]` — scripted absolute-position click sequences

```ini
[fixed clicks]
clicks1=(75,165)(80,90)[234,234]
button1=CapsLock
repeat1=5
translation1=200,200
```

`(x,y)` = left click, `[x,y]` = right click. `button` triggers the sequence; `repeat` re-runs
it shifting each pass by `translation`; `go_back` (default true) restores the cursor;
`delay` (25) between clicks. (`cursor_speed` existed only in older builds — removed Oct 2025,
cursor now always moves instantly.)
Use case: 1-button pet summon + set-aggressive (post #250), GDStash mass-generate.

### `[relative clicks]` — click grids relative to cursor (GDStash)

`buttonX`, `rowsX`, `columnsX`, `widthX`, `heightX`, `delay` (25). See post #253.

### `[hacker]` — optional GDHacker.exe integration

Inert unless GDHacker.exe is present (`hacker_dir`, default: script dir) and keys are set.
`speeds` (`2,1` — cycled by `speed_toggle`), `freeze_tributes` (false), `stats_toggle`
(DPS/stats window), `faster_camera` (false). We don't use this.

## Post-2022 sections (in `current_source_extracted.ahk`, not the 2022 mirror)

Semantics below verified against the extracted Oct 2025 source, not just forum prose.

### `[general]` additions

```ini
press_duration=50   ; ms the key is held down inside each emitted keystroke.
                    ; default -1 (off). Grim Dawn doesn't need it; some games
                    ; (Slormancer, Lost Ruins) drop instant keystrokes.
comment=//          ; inline-comment marker: suspend_key=Tab//tralala
                    ; only valid AFTER a config value on the same line
```

### `[hold toggles]` — tap a toggle key at hold-start and hold-end

Not a hold-passthrough: the toggle key is *pressed once* when the trigger goes down and
*pressed once again* on release — for wrapping a mode-switch around a hold. Canonical use:
weapon-swap on press, cast from the other set, swap back on release; or keep loot labels
visible while any attack button is held.

```ini
[hold toggles]
hold1=RButton:Space          ; Space tapped when RMB goes down, tapped again on release

hold2=RButton,Space,A:RAlt   ; several triggers share one toggle;
time_out2=2000               ; the closing tap fires 2s after the last trigger activity
```

`holdX=trigger[,trigger...]:toggle_key`, `time_outX` (default 0 = tap immediately on release).

### `[gamepad]` — one controller button → centered cast

Registers AHK joystick hotkey `Joy<button_nr>` (first controller). On press (game window
active): warps cursor to screen center minus `vertical_shift` (alternating ±1 px so the
game re-registers the position), waits `delay` ms, sends `key`. Moving the cursor is what
flips GD from gamepad to mouse/kb mode; flick the analog stick afterward to flip back.
Built for Inquisitor Seal-style ground-target self-casts; skill on RMB works best.

```ini
[gamepad]
button_nr=6         ; find yours by running AHK's JoyDetect helper once (PS4 R1 = 6)
key=RButton         ; the mouse/kb key the skill is bound to in-game
delay=40            ; ms between cursor warp and key press
vertical_shift=-20  ; y-correction for where "centered" lands
```

All four keys **mandatory**; **only one entry** (keys are not numbered — one gamepad
button per config). Big Picture not required. Known bug (posts #681, #750–757,
never fixed): character can get stuck in place recasting the centered skill; if hit,
try running as admin or windowed mode.

### `[hacker]` additions (all need the separate GDHacker.exe)

```ini
speed_initial=1.5         ; set game speed once at launch
speed_initial_delay=30000 ; ms to wait before doing so
faster_camera=4           ; keyboard camera-rotation speed: 0 normal,
                          ; positive faster, negative slower (non-linear)
freeze_tributes=true
```

## Recipe: controller-friendly buff bot (our use case)

The point: AHK presses **keyboard** keys, so short-cooldown buffs/debuffs need zero
controller buttons. Bind them to keyboard slots the controller never uses; let the tool
fire them.

```ini
[general]
game_window_id=ahk_exe Grim Dawn.exe
suspend_key=F12

[autocast by toggle]
autocast_on_launch=true

; buff bound to keyboard 8, ~18s uptime -> recast every 16s,
; resync timer if we ever cast it manually
cast1=F11:8
delay1=16000
reset_key1=8

; two short-cooldown buffs on 9/0, recast every 5s but never mid-fight
cast2=F11:9,0
delay2=5000
inner_delay2=400
not_hold_keys2=LButton,RButton
```

Then re-cover the fight window with `[autocast by hold]` on the attack button:

```ini
[autocast by hold]
; while holding RMB (attack): re-fire 9/0 every 6s, starting 500ms in
cast1=RButton:9,0
initial_delay1=500
delay1=6000
inner_delay1=300
```

Tuning rules of thumb from the thread: ~200 ms per press of headroom before the next
feature on the same button (`initial_delay`); GD drops inputs during other skill
animations, so for must-not-miss casts use several timed presses
(`cast=...:7,7,7` + `inner_delay`) instead of one.
