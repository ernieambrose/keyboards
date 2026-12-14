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
