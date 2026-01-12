#NoEnv
#SingleInstance Force
#Persistent
#InstallKeybdHook
#InstallMouseHook
SendMode Input

armed := false
locked := false
video := "https://www.youtube.com./shorts/uq5ULv3WA9o"

; ================= HOTKEYS =================
F8::  ; 
armed := true
SoundBeep, 1500
return

F9::  ; 
armed := false
locked := false
SoundBeep, 800
return


; ================= TRIGGER (ONLY WHEN ARMED) =================
#If (armed)

~*a::StartPrank()
~*b::StartPrank()
~*c::StartPrank()
~*d::StartPrank()
~*e::StartPrank()
~*f::StartPrank()
~*g::StartPrank()
~*h::StartPrank()
~*i::StartPrank()
~*j::StartPrank()
~*k::StartPrank()
~*l::StartPrank()
~*m::StartPrank()
~*n::StartPrank()
~*o::StartPrank()
~*p::StartPrank()
~*q::StartPrank()
~*r::StartPrank()
~*s::StartPrank()
~*t::StartPrank()
~*u::StartPrank()
~*v::StartPrank()
~*w::StartPrank()
~*x::StartPrank()
~*y::StartPrank()
~*z::StartPrank()

#If


StartPrank() {
    global armed, locked, video
    if (!armed || locked)
        return

    armed := false
    locked := true

    Send, ^t
    Sleep, 300
    SendInput, %video%
    Sleep, 150
    Send, {Enter}
}


; ================= BLOCK INPUT WHEN LOCKED =================
#If (locked)

; ---- MOUSE ----
*LButton::return
*RButton::return
*MButton::return
*XButton1::return
*XButton2::return
*WheelUp::return
*WheelDown::return
*WheelLeft::return
*WheelRight::return

; ---- LETTER KEYS ----
*a::return
*b::return
*c::return
*d::return
*e::return
*f::return
*g::return
*h::return
*i::return
*j::return
*k::return
*l::return
*m::return
*n::return
*o::return
*p::return
*q::return
*r::return
*s::return
*t::return
*u::return
*v::return
*w::return
*x::return
*y::return
*z::return

; ---- NUMBER KEYS ----
*0::return
*1::return
*2::return
*3::return
*4::return
*5::return
*6::return
*7::return
*8::return
*9::return

; ---- ARROW KEYS ----
*Up::return
*Down::return
*Left::return
*Right::return

; ---- ENTER KEYS ----
*Enter::return
*NumpadEnter::return

; ---- OTHER KEYS ----
*Esc::return
*Tab::return
*Space::return
*Backspace::return
*Delete::return
*Insert::return
*Home::return
*End::return
*PgUp::return
*PgDn::return

; ---- FUNCTION KEYS (BLOCK ALL EXCEPT F8 & F9) ----
*F1::return
*F2::return
*F3::return
*F4::return
*F5::return
*F6::return
*F7::return
*F10::return
*F11::return
*F12::return

; ---- SYSTEM KEYS ----
!F4::return
!Tab::return
^Esc::return
#L::return
LWin::return
RWin::return

#If
