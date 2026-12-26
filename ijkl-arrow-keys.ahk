#Requires AutoHotkey v2.0
#SingleInstance Force
; IJKL -> Arrow keys, for keyboards without arrow keys (60% / compact boards)
; CapsLock or Right Alt toggles the mapping (caps function is disabled while running)
; Add your own game window title below to auto-disable inside it.

enabled := true
SetCapsLockState "AlwaysOff"
TrayTip "IJKL mapped to arrow keys (CapsLock to toggle)", "ijkl-arrow-keys", "Iconi"

ToggleMap(*) {
    global enabled := !enabled
    TrayTip enabled ? "IJKL mapped to arrow keys" : "Mapping off, IJKL types normally", "ijkl-arrow-keys", "Iconi"
    SoundBeep enabled ? 880 : 440, 120
}

CapsLock::ToggleMap
RAlt::ToggleMap

; Example: disable inside a window whose title contains "My Game"
; #HotIf enabled and not WinActive("My Game")
#HotIf enabled
i::Up
k::Down
j::Left
l::Right
#HotIf
