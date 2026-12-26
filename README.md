# ijkl-arrow-keys

Turn **IJKL** into arrow keys on Windows, for compact keyboards that have no arrow keys (60% boards, some laptop-style keyboards). Handy for two-player web games (one player on WASD, the other on IJKL-as-arrows) and anything else that expects arrows.

## Keys

| Key | Acts as |
| --- | --- |
| I | ↑ Up |
| K | ↓ Down |
| J | ← Left |
| L | → Right |
| CapsLock / Right Alt | Toggle mapping on/off (with a beep: high = on, low = off) |

While the script runs, CapsLock no longer toggles capital letters — it only switches the mapping, so you can type normally with the mapping off.

## Install

1. Install [AutoHotkey v2](https://www.autohotkey.com/).
2. Download `ijkl-arrow-keys.ahk` and double-click it. A tray tip confirms it is running.
3. Optional autostart: press `Win+R`, type `shell:startup`, and put a shortcut to the script in that folder.

## Customizing

- **Different toggle key**: edit the `CapsLock::ToggleMap` / `RAlt::ToggleMap` lines.
- **Disable inside a specific app/game** (e.g. a game that uses JKLI natively): uncomment the `#HotIf enabled and not WinActive("My Game")` line, put your window title in it, and remove the plain `#HotIf enabled` line.
- **Different movement keys**: change the `i::Up` block.

## Notes

- Windows only (AutoHotkey).
- Some anti-cheat systems dislike key remapping; use at your own discretion in competitive games.
- MIT licensed.
