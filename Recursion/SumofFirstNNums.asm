.code
main PROC
    push 5                       ; argument n = 5
    call CalcSum                 ; EAX = 15
    call WriteDec
    call Crlf
    exit
main ENDP

CalcSum PROC
    push ebp
    mov ebp, esp

    mov eax, [ebp + 8]           ; EAX = n (first parameter)
    cmp eax, 0                   ; base case: if n <= 0, return 0
    jle BaseCase

    dec eax
    push eax                     ; push (n - 1)
    call CalcSum                 ; EAX = CalcSum(n - 1)

    add eax, [ebp + 8]           ; EAX = n + CalcSum(n - 1)
    jmp Done

BaseCase:
    mov eax, 0

Done:
    pop ebp
    ret 4                        ; clean up 1 DWORD parameter (4 bytes)
CalcSum ENDP
END main
