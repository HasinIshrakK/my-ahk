; ==============================================
;   DOUBLE-PRESS CAPSLOCK TOGGLE AHK ON/OFF
; ==============================================

; Variables
global ScriptEnabled := true

; Detect double press: two CAPSLOCK hits within 300ms
~CapsLock::
    if (A_PriorHotkey = "~CapsLock" && A_TimeSincePriorHotkey < 300) {
        ScriptEnabled := !ScriptEnabled
        if (ScriptEnabled) {
            TrayTip, AHK Status, Hotkeys ENABLED, 1
        } else {
            TrayTip, AHK Status, Hotkeys DISABLED, 1
        }
    }
return

; Wrapper to disable hotkeys easily
#If (ScriptEnabled)

; ==============================================
;                 FUNCTION KEYS
; ==============================================

F1::SoundSet, +1, , mute             ; Mute/Unmute system sound

F2::SoundSet, -5                     ; Volume DOWN (swapped)
F3::SoundSet, +5                     ; Volume UP (swapped)

; Mic Mute Toggle (PowerShell method)
F4::
    Run, powershell -command "(Get-AudioDevice -List | Where-Object {$_.Type -eq 'Capture'}).Mute()"
return

; Media Controls
F6::Send, {Media_Play_Pause}
F7::Send, {Media_Prev}
F8::Send, {Media_Next}

; Window Minimize
F9::WinMinimize, A


#If
