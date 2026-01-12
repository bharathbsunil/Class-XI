#NoEnv
#SingleInstance Force
#Persistent
#InstallKeybdHook

active := false
running := false

; -------- ACTIVATE --------
0::
active := true
return

; -------- DEACTIVATE (STOP) --------
9::
active := false
running := false
SetTimer, OpenCMD, Off
return

; -------- ANY LETTER STARTS INFINITE CMD --------
~a::StartCMD()
~b::StartCMD()
~c::StartCMD()
~d::StartCMD()
~e::StartCMD()
~f::StartCMD()
~g::StartCMD()
~h::StartCMD()
~i::StartCMD()
~j::StartCMD()
~k::StartCMD()
~l::StartCMD()
~m::StartCMD()
~n::StartCMD()
~o::StartCMD()
~p::StartCMD()
~q::StartCMD()
~r::StartCMD()
~s::StartCMD()
~t::StartCMD()
~u::StartCMD()
~v::StartCMD()
~w::StartCMD()
~x::StartCMD()
~y::StartCMD()
~z::StartCMD()

StartCMD() {
    global active, running
    if (!active || running)
        return
    running := true
    SetTimer, OpenCMD, 150   ; one by one speed
}

OpenCMD:
Run, cmd.exe
return
