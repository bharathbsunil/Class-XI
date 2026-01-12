#NoEnv
#SingleInstance Force
SendMode Input

paused := false  ; toggle video state
active := false  ; toggle script active/inactive

; ================= ACTIVATE / DEACTIVATE =================
F4::  
active := !active
return

; ================= MIDDLE CLICK =================
MButton::
if (!active)
    return  ; do nothing if script is not active

paused := !paused

if (paused) {
    ; First press → pause YouTube and minimize windows
    Send, {Space}  ; pause video
    Sleep, 100
    Send, #d       ; Windows + D → minimize all
} else {
    ; Second press → resume YouTube and restore windows
    Send, #d       ; Windows + D → restore all
    Sleep, 100
    Send, {Space}  ; play video
}
return
