Power PROTO, base:DWORD, exp:DWORD

.code
main PROC
    INVOKE Power, 2, 5           ; EAX = 32
    call WriteDec
    call Crlf
    exit
main ENDP

Power PROC USES ebx,
    base:DWORD,
    exp:DWORD

    mov eax, exp
    cmp eax, 0                   ; base case: base^0 = 1
    je BaseCase

    dec eax
    INVOKE Power, base, eax      ; EAX = base^(exp - 1)

    mov ebx, base
    mul ebx                      ; EAX = base * base^(exp - 1)
    ret

BaseCase:
    mov eax, 1
    ret
Power ENDP
END main
