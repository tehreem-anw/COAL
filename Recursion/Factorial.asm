INCLUDE Irvine32.inc

Factorial PROTO, n:DWORD

.code
main PROC
    INVOKE Factorial, 5          ; EAX = 120
    call WriteDec
    call Crlf
    exit
main ENDP

Factorial PROC USES ebx,
    n:DWORD

    mov eax, n
    cmp eax, 1                   ; base case: if n <= 1, return 1
    jbe BaseCase

    dec eax                      ; EAX = n - 1
    INVOKE Factorial, eax        ; EAX = Factorial(n - 1)

    mov ebx, n                   ; reload current n (safe on stack!)
    mul ebx                      ; EAX = n * Factorial(n - 1)
    ret

BaseCase:
    mov eax, 1
    ret
Factorial ENDP
END main
