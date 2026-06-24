#Requires AutoHotkey v2.0
#SingleInstance Force
#UseHook
#MaxThreadsPerHotkey 1

; Toggle the long-press layer with Ctrl+Alt+G.
^!g::{
    Suspend "Permit"
    Suspend -1
    TrayTip "German Long Press", A_IsSuspended ? "Paused" : "Active", 1200
}

IsEnglishKeyboard() {
    hwnd := WinGetID("A")
    threadId := DllCall("GetWindowThreadProcessId", "Ptr", hwnd, "UInt*", 0, "UInt")
    layout := DllCall("GetKeyboardLayout", "UInt", threadId, "Ptr")
    langId := layout & 0xFFFF
    primaryLangId := langId & 0x03FF
    return primaryLangId = 0x09
}

HoldOrTap(key, tapText, holdText, timeout := 0.25) {
    if KeyWait(key, "T" timeout) {
        SendText tapText
    } else {
        SendText holdText
        KeyWait key
    }
}

#HotIf IsEnglishKeyboard()
$a::HoldOrTap("a", "a", "ä")
$+a::HoldOrTap("a", "A", "Ä")

$o::HoldOrTap("o", "o", "ö")
$+o::HoldOrTap("o", "O", "Ö")

$u::HoldOrTap("u", "u", "ü")
$+u::HoldOrTap("u", "U", "Ü")

$s::HoldOrTap("s", "s", "ß")

$1::HoldOrTap("1", "1", "!")
$2::HoldOrTap("2", "2", "@")
$3::HoldOrTap("3", "3", "#")
$4::HoldOrTap("4", "4", "$")
$5::HoldOrTap("5", "5", "%")
$6::HoldOrTap("6", "6", "^")
$7::HoldOrTap("7", "7", "&")
$8::HoldOrTap("8", "8", "*")
$9::HoldOrTap("9", "9", "(")
$0::HoldOrTap("0", "0", ")")
#HotIf
