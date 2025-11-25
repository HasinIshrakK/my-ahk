; ==============================================
;   DOUBLE-PRESS CAPSLOCK TOGGLE AHK ON/OFF
;   + TOP-LEFT INDICATOR
; ==============================================

global ScriptEnabled := true

; Create tiny indicator square (8x8 px)
Gui, Indicator:New, -Caption +AlwaysOnTop +ToolWindow +Disabled +E0x20
Gui, Indicator:Color, 00FF00
Gui, Indicator:Show, x0 y0 w8 h8, Indicator

; Detect double press: two CAPSLOCK hits within 300ms
~CapsLock::
    if (A_PriorHotkey = "~CapsLock" && A_TimeSincePriorHotkey < 300) {
        ScriptEnabled := !ScriptEnabled

        if (ScriptEnabled) {
            Gui, Indicator:Color, 00FF00   ; green stays on
            Gui, Indicator:Show
        } else {
            Gui, Indicator:Color, FF0000   ; red flash
            Gui, Indicator:Show
            SetTimer, RestoreGreen, -700
        }
    }
return

RestoreGreen:
    if (ScriptEnabled) {
        Gui, Indicator:Color, 00FF00
        Gui, Indicator:Show
    } else {
        Gui, Indicator:Hide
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
