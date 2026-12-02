INCLUDE Irvine32.inc

.data
plain  BYTE "COAL", 0
cipher BYTE 5 DUP(?)

.code
main PROC
    cld
    mov esi, OFFSET plain       ; Read pointer
    mov edi, OFFSET cipher      ; Write pointer
    mov ecx, 4                  ; 4 characters to encrypt

EncryptLoop:
    lodsb                       ; AL = [ESI], ESI++
    add al, 1                   ; Caesar shift +1 ('C'->'D', 'O'->'P', etc.)
    stosb                       ; [EDI] = AL, EDI++
    loop EncryptLoop

    mov BYTE PTR [edi], 0       ; Append null terminator at the end
    mov edx, OFFSET cipher
    call WriteString            ; Output: "DPBM"
    call Crlf
    exit
main ENDP
END main
