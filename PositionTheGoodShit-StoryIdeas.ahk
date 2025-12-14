; AutoHotkey v1.1+ — runs immediately, no debug popups, no admin required (unless Firefox is elevated)
#NoEnv
SendMode Input
SetWorkingDir %A_ScriptDir%
SetTitleMatchMode, 2
DetectHiddenWindows, On

; --- Title substrings to match (edit if needed) ---
rules := []
rules.Push({pattern: "Story Ideas"})

; Run immediately on script start
ApplyLayout()

; --- Apply layout using screen-relative rectangles ---
ApplyLayout() {
    global rules
    sw := A_ScreenWidth
    sh := A_ScreenHeight / 2 - 25 + 16
	
    ; left third
    leftW := Floor(sw / 2) + 14
    leftX := 1273
    leftY := 0 + 720 + 16
    leftH := sh

    ; map rules to rectangles in same order as rules array
    rects := []
    rects.Push({x:leftX, y:leftY, w:leftW, h:leftH})        ; first rule -> left third

    WinGet, idCount, List, ahk_exe firefox.exe
    if (idCount = 0) {
        return
    }

    Loop, %idCount% {
        this_id := idCount%A_Index%
        WinGetTitle, title, ahk_id %this_id%
        Loop, % rules.Length() {
            rule := rules[A_Index]
            if InStr(title, rule.pattern) {
                WinRestore, ahk_id %this_id%
                Sleep, 80
                r := rects[A_Index]
                WinMove, ahk_id %this_id%, , % r.x, % r.y, % r.w, % r.h
                Sleep, 50
                break
            }
        }
    }
}
