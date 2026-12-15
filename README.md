# keyboards

Configs for my keyboards and macropads, plus the macOS scripts some keys trigger.

## Devices

One folder per device:

| Folder | Device | File | Load with |
|---|---|---|---|
| `doio-megalodon/` | DOIO Megalodon (KB16-01) macropad | `via-layout.json` | [VIA](https://usevia.app): Save + Load > Load |
| `keychron-k5-max/` | Keychron K5 Max RGB | `launcher-keymap.json` | [Keychron Launcher](https://launcher.keychron.com): import keymap |

To update: export from the tool, overwrite the file in the device's folder, commit.

Don't hand-edit `launcher-keymap.json`. It carries an MD5 checksum that Launcher may check on import.

### Megalodon custom firmware

`doio-megalodon/custom_rgb/` is a QMK keymap (`keymap.c`, `rules.mk`) for a custom firmware build. VIA stays enabled, so `via-layout.json` still controls the key assignments. What the firmware adds:

- The 4x4 grid lights up in a different color per layer: blue (1, general macOS), amber (2, SDR++), green (3), violet (4).
- The top row stays cyan on every layer, marking the macOS keys that work everywhere.
- Layer 4 holds RGB controls and `QK_BOOT` (enter bootloader to flash).

To build: link `keyboards/doio/kb16/keymaps/custom_rgb` in a `qmk_firmware` checkout to this folder (rev1 and rev2 share it), then run `qmk compile -kb doio/kb16/rev2 -km custom_rgb`. Compiled `.bin` files don't go in this repo.

```
ln -s ~/Projects/keyboards/doio-megalodon/custom_rgb ~/qmk_firmware/keyboards/doio/kb16/keymaps/custom_rgb
```

## macOS key actions

[skhd](https://github.com/koekeishiya/skhd) turns some macropad keys into actions. `~/.skhdrc` is a symlink to `skhdrc` here, so edits in the repo take effect after `skhd --reload`.

| Key | Action |
|---|---|
| `F18` | Open Music |
| `F19` | Toggle favorite on the current Music track (`toggle-favorite.applescript`) |
| `Ctrl+Opt+Cmd+\` | Hide the frontmost app; press again to bring it back (`toggle-hide.applescript`) |

`skhdrc` calls the scripts by their path in this repo, so keep them at the top level or update `skhdrc` if they move.


## DOIO Megalodon KB16 (`rev2`) Reference

### Shared Controls Across All Layers
* **Top-Left Small Knob (System Audio):** CCW = Volume Down (`KC_VOLD`) | CW = Volume Up (`KC_VOLU`) | Press = Mute (`KC_MUTE`)
* **Row 1 (Top Row — Locked to Cyan RGB):**
  * **Col 1:** Toggle Fullscreen (`LCTL(LGUI(KC_F))`)
  * **Col 2:** Region Screenshot (`LGUI(LSFT(KC_4))`)
  * **Col 3:** Toggle Hide / Unhide Active App (`LCAG(KC_BSLS)` → `skhd` + `toggle-hide.applescript`)
  * **Col 4:** Mission Control (`LCTL(KC_UP)`)

---

### Layer 0 (`OLED 1` — General macOS & Media)
*Backlight: Soft Blue (with Cyan top row)*

* **Top-Right Small Knob:** CCW = Previous Tab (`LCTL(LSFT(KC_TAB))`) | CW = Next Tab (`LCTL(KC_TAB)`) | Press = Cycle OLED Layer
* **Large Bottom-Right Knob:** CCW = Scroll Down (`KC_MS_WH_DOWN`) | CW = Scroll Up (`KC_MS_WH_UP`) | Press = Play / Pause (`KC_MPLY`)

| Row | Column 1 | Column 2 | Column 3 | Column 4 |
| :--- | :--- | :--- | :--- | :--- |
| **Row 1 (Cyan)** | **Fullscreen** (`Ctrl+Cmd+F`) | **Screenshot** (`Cmd+Shift+4`) | **Hide/Unhide App** (`LCAG(\)` / `skhd`) | **Mission Control** (`Ctrl+Up`) |
| **Row 2** | **Focus Music** (`KC_F18` / `skhd`) | **Prev Track** (`KC_MPRV`) | **Next Track** (`KC_MNXT`) | **Favorite Toggle** (`KC_F19` / `skhd`) |
| **Row 3** | **Browser Back** (`Cmd+[`) | **Browser Forward** (`Cmd+]`) | **Reopen Tab** (`Cmd+Shift+T`) | **Close Tab/Win** (`Cmd+W`) |
| **Row 4** | **Undo** (`Cmd+Z`) | **Copy** (`Cmd+C`) | **Paste** (`Cmd+V`) | **Lock Screen** (`Ctrl+Cmd+Q`) |

---

### Layer 1 (`OLED 2` — SDR++ Controls)
*Backlight: Warm Amber/Orange (with Cyan top row)*

* **Top-Left Small Knob:** Inherited via `KC_TRNS` (Volume Down / Volume Up / Mute)
* **Top-Right Small Knob:** CCW = Step Hovered Digit/Slider Down (`KC_DOWN`) | CW = Step Hovered Digit/Slider Up (`KC_UP`) | Press = Cycle OLED Layer
* **Large Bottom-Right Knob:** CCW = VFO Step Left — 2× Snap Interval (`KC_LEFT`) | CW = VFO Step Right — 2× Snap Interval (`KC_RGHT`) | Press = Confirm (`KC_ENT`)

| Row | Column 1 | Column 2 | Column 3 | Column 4 |
| :--- | :--- | :--- | :--- | :--- |
| **Row 1 (Cyan)** | **Fullscreen** (`▽`) | **Screenshot** (`▽`) | **Hide/Unhide App** (`▽`) | **Mission Control** (`▽`) |
| **Row 2** | **Prev Slider** (`Shift+Tab`) | **Next Slider** (`Tab`) | **Type Slider Value** (`Left Ctrl` + Click) | **Confirm / Enter** (`Enter`) |
| **Row 3** | **1× VFO Left** (`Left`) | **1× VFO Right** (`Right`) | **Backspace** (`Backspace`) | **`000` Zeros** (`M0` Macro) |
| **Row 4** | **Toggle Side Menu** (`Menu` / `KC_APP`) | **Digit / Slider Up** (`Up`) | **Digit / Slider Down** (`Down`) | **Jump to OLED 1** (`TO(0)`) |

### Utility & Firmware Notes
* **Bootloader Mode:** Switch to **Layer 3 (`OLED 4`)** and press **Row 4, Column 4** (`RESET`), then flash `doio_kb16_rev2_custom_rgb.bin` via QMK Toolbox.
* **Custom Firmware Source:** `~/Projects/keyboards/doio-megalodon/custom_rgb/` (compiled via `qmk compile -kb doio/kb16/rev2 -km custom_rgb`).

---

## Keychron K5 Max (`Mac Layer 0`) Customizations
* **`Home`:** `Cmd + Left` (`LGUI(KC_LEFT)`) — jump to start of line without macOS `KC_HOME` input freeze.
* **`End`:** `Cmd + Right` (`LGUI(KC_RGHT)`) — jump to end of line without macOS `KC_END` input freeze.
* **`Del` (above arrows):** `Cmd + Backspace` (`LGUI(KC_BSPC)`) — moves selected Finder items to Trash.
* **`○` `△` `□` `✕` (above numpad):** `F13`–`F16` (available for macOS Shortcuts / custom app hotkeys).
EOF
