INCLUDE Irvine32.inc

Str_trim_leading PROTO,
    pString:PTR BYTE,
    char:BYTE

.data
str1 BYTE "###ABC", 0                   ; expected: [ABC]
str2 BYTE "#A#B#C#", 0                  ; expected: [A#B#C#] (keeps middle/end)
str3 BYTE "ABC", 0                      ; expected: [ABC]    (no leading match)
str4 BYTE "####", 0                     ; expected: []       (all match)
str5 BYTE 0                             ; expected: []       (empty string)
str6 BYTE "   Hello", 0                 ; expected: [Hello]  (leading spaces)

msg1 BYTE "Test 1 (leading #):   [", 0
msg2 BYTE "Test 2 (mid/end #):   [", 0
msg3 BYTE "Test 3 (no match):    [", 0
msg4 BYTE "Test 4 (all match):   [", 0
msg5 BYTE "Test 5 (empty):       [", 0
msg6 BYTE "Test 6 (spaces):      [", 0

.code
main PROC
    ; Test 1
    INVOKE Str_trim_leading, ADDR str1, '#'
    mov edx, OFFSET msg1
    call WriteString
    mov edx, OFFSET str1
    call WriteString
    mov al, ']'
    call WriteChar
    call Crlf

    ; Test 2
    INVOKE Str_trim_leading, ADDR str2, '#'
    mov edx, OFFSET msg2
    call WriteString
    mov edx, OFFSET str2
    call WriteString
    mov al, ']'
    call WriteChar
    call Crlf

    ; Test 3
    INVOKE Str_trim_leading, ADDR str3, '#'
    mov edx, OFFSET msg3
    call WriteString
    mov edx, OFFSET str3
    call WriteString
    mov al, ']'
    call WriteChar
    call Crlf

    ; Test 4
    INVOKE Str_trim_leading, ADDR str4, '#'
    mov edx, OFFSET msg4
    call WriteString
    mov edx, OFFSET str4
    call WriteString
    mov al, ']'
    call WriteChar
    call Crlf

    ; Test 5
    INVOKE Str_trim_leading, ADDR str5, '#'
    mov edx, OFFSET msg5
    call WriteString
    mov edx, OFFSET str5
    call WriteString
    mov al, ']'
    call WriteChar
    call Crlf

    ; Test 6
    INVOKE Str_trim_leading, ADDR str6, ' '
    mov edx, OFFSET msg6
    call WriteString
    mov edx, OFFSET str6
    call WriteString
    mov al, ']'
    call WriteChar
    call Crlf

    exit
main ENDP

;---------------------------------------------------------------
; Str_trim_leading
; Removes all leading occurrences of a given character from a
; null-terminated string in place.
; Receives:
;   pString = pointer to null-terminated string
;   char    = leading character to strip
; Returns:
;   Modified string at pString (all registers preserved)
;---------------------------------------------------------------
Str_trim_leading PROC USES eax ebx esi edi,
    pString:PTR BYTE,
    char:BYTE

    mov esi, pString                    ; ESI scans past leading matches
    mov edi, pString                    ; EDI stays at start of buffer
    mov bl, char                        ; BL = character to remove

SkipLoop:
    mov al, [esi]
    cmp al, 0                           ; stop at null terminator
    je ShiftStart
    cmp al, bl                          ; stop at first non-matching char
    jne ShiftStart
    inc esi
    jmp SkipLoop

ShiftStart:
    cmp esi, edi                        ; nothing matched at the front?
    je Done                             ; skip copying entirely

CopyLoop:
    mov al, [esi]                       ; copy remaining bytes left
    mov [edi], al                       ; (including the trailing 0)
    cmp al, 0
    je Done
    inc esi
    inc edi
    jmp CopyLoop

Done:
    ret                                 ; restores edi, esi, ebx, eax & RET 8
Str_trim_leading ENDP

END main
