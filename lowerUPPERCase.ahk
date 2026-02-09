!+u:: ; Alt + Shift + U
{
    OldClipboard := A_Clipboard
    A_Clipboard := "" 
    
    Send "^c"
    if !ClipWait(0.5)
        return

    Text := A_Clipboard
    Len := StrLen(Text)

    ; Cycle Logic: Lower -> UPPER -> Title -> Sentence -> (Back to Lower)
    if (Text == StrUpper(Text) && Len > 1) {
        NewText := StrTitle(Text)
    } 
    else if (Text == StrTitle(Text)) {
        ; Sentence Case: Capitalize first letter, rest lowercase
        NewText := StrUpper(SubStr(Text, 1, 1)) . StrLower(SubStr(Text, 2))
    }
    else if (Text == StrUpper(SubStr(Text, 1, 1)) . StrLower(SubStr(Text, 2))) {
        NewText := StrLower(Text)
    }
    else {
        NewText := StrUpper(Text)
    }

    A_Clipboard := NewText
    Send "^v"
    
    ; Re-select the text so you can press the shortcut again immediately
    ; We wait a tiny bit for the paste to register
    Sleep 50 
    Send "+{Left " Len "}" 

    Sleep 100
    A_Clipboard := OldClipboard
}