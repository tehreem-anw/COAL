Fib PROTO, n:DWORD

.code
main PROC
    INVOKE Fib, 6                ; EAX = 8 (0,1,1,2,3,5,8)
    call WriteDec
    call Crlf
    exit
main ENDP

Fib PROC,
    n:DWORD

    LOCAL firstVal:DWORD         ; saves Fib(n - 1) safely on stack

    mov eax, n
    cmp eax, 0                   ; Fib(0) = 0
    je ReturnVal
    cmp eax, 1                   ; Fib(1) = 1
    je ReturnVal

    ; Compute Fib(n - 1)
    dec eax
    INVOKE Fib, eax
    mov firstVal, eax            ; SAVE result before second call!

    ; Compute Fib(n - 2)
    mov eax, n
    sub eax, 2
    INVOKE Fib, eax

    add eax, firstVal            ; EAX = Fib(n - 2) + Fib(n - 1)

ReturnVal:
    ret
Fib ENDP
END main
