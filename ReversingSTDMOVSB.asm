INCLUDE Irvine32.inc

.data
msg BYTE "ABCDE", 0             ; Shift characters right by 1 slot -> "AABCDE"
    BYTE 2 DUP(?)               ; Extra padding space

.code
main PROC
    std                         ; Set Direction Flag (DF = 1 -> move backward)
    mov esi, OFFSET msg + 4     ; Start at 'E' (last character)
    mov edi, OFFSET msg + 5     ; Destination 1 byte to the right
    mov ecx, 5                  ; Copy 5 characters backward ('E' down to 'A')
    rep movsb                   ; Copies right-to-left without overwriting data!

    cld                         ; ALWAYS reset DF = 0 when done!
    mov BYTE PTR [msg + 6], 0   ; Null-terminate at new end
    mov edx, OFFSET msg
    call WriteString            ; Output: "AABCDE"
    call Crlf
    exit
main ENDP
END main
