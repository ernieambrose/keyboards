# keyboards

Configs for my keyboards and macropads (VIA/Vial layouts and similar).

One folder per device:

| Folder | Device | File | Load with |
|---|---|---|---|
| `doio-megalodon/` | DOIO Megalodon (KB16-01) macropad | `via-layout.json` | [VIA](https://usevia.app): Save + Load > Load |
| `keychron-k5-max/` | Keychron K5 Max RGB | `launcher-keymap.json` | [Keychron Launcher](https://launcher.keychron.com): Keymap > Import |

To update: export from the tool, overwrite the file in the device's folder, commit.

Don't hand-edit `launcher-keymap.json`. It carries an MD5 checksum that Launcher may check on import.
