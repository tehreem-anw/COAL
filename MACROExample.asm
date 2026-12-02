INCLUDE Irvine32.inc

mPrintVar MACRO varName
    .data
    msg_&varName BYTE "&varName = ", 0   ; & expands varName inside name & string!
    .code
    push eax
    push edx
    mov edx, OFFSET msg_&varName
    call WriteString
    mov eax, varName
    call WriteDec
    call Crlf
    pop edx
    pop eax
ENDM

.data
score DWORD 95
level DWORD 4

.code
main PROC
    mPrintVar score             ; Creates msg_score BYTE "score = ", 0 and prints it
    mPrintVar level             ; Creates msg_level BYTE "level = ", 0 and prints it
    exit
main ENDP
END main
