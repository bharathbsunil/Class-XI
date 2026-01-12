#NoEnv
#SingleInstance Force
SendMode Input

armed := false

; ================= HOTKEYS =================
1::  ; Top row 1 = arm the launcher
armed := true
return

9::  ; Top row 9 = disarm the launcher
armed := false
return

; ================= LETTER HOTKEYS =================
#If (armed)  ; Letters only work if armed

~a::TypeLink("https://www.youtube.com/watch?v=BxzQCCsXph0")
~b::TypeLink("https://www.youtube.com/watch?v=m7GWGLkPepU")
~c::TypeLink("https://www.youtube.com/watch?v=VIDEO_ID_C")
~d::TypeLink("https://www.youtube.com/watch?v=VIDEO_ID_D")
~e::TypeLink("https://www.youtube.com/watch?v=VIDEO_ID_E")
~f::TypeLink("https://www.youtube.com/watch?v=VIDEO_ID_F")
~g::TypeLink("https://www.youtube.com/watch?v=VIDEO_ID_G")
~h::TypeLink("https://www.youtube.com/shorts/7fTHD07Q9Pw")
~i::TypeLink("https://www.youtube.com/watch?v=VIDEO_ID_I")
~j::TypeLink("https://www.youtube.com/watch?v=VIDEO_ID_J")
~k::TypeLink("https://www.youtube.com/watch?v=VIDEO_ID_K")
~l::TypeLink("https://www.youtube.com/watch?v=VIDEO_ID_L")
~m::TypeLink("https://www.youtube.com/watch?v=VIDEO_ID_M")
~n::TypeLink("https://www.youtube.com/watch?v=VIDEO_ID_N")
~o::TypeLink("https://www.youtube.com/watch?v=VIDEO_ID_O")
~p::TypeLink("https://www.youtube.com/watch?v=VIDEO_ID_P")
~q::TypeLink("https://www.youtube.com/watch?v=VIDEO_ID_Q")
~r::TypeLink("https://www.youtube.com/watch?v=VIDEO_ID_R")
~s::TypeLink("https://www.youtube.com/shorts/E1IHkXT8HBE")
~t::TypeLink("https://www.youtube.com/watch?v=VIDEO_ID_T")
~u::TypeLink("https://www.youtube.com/watch?v=VIDEO_ID_U")
~v::TypeLink("https://www.youtube.com/watch?v=VIDEO_ID_V")
~w::TypeLink("https://www.youtube.com/watch?v=VIDEO_ID_W")
~x::TypeLink("https://www.youtube.com/watch?v=VIDEO_ID_X")
~y::TypeLink("https://www.youtube.com/watch?v=VIDEO_ID_Y")
~z::TypeLink("https://www.youtube.com/watch?v=VIDEO_ID_Z")

#If  ; end context-sensitive hotkeys

; ================= FUNCTION =================
TypeLink(link) {
    global armed
    if (!armed)
        return

    ; Open new tab, type URL, press Enter
    Send, ^t
    Sleep, 200
    SendInput, %link%
    Sleep, 150
    Send, {Enter}
}
