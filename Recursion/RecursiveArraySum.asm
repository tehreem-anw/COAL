ArraySumRec PROTO, pArr:PTR DWORD, count:DWORD

.data
arr DWORD 4, 7, 2, 9, 3          ; sum = 25

.code
main PROC
    INVOKE ArraySumRec, ADDR arr, LENGTHOF arr
    call WriteDec                ; Prints 25
    call Crlf
    exit
main ENDP

ArraySumRec PROC USES esi,
    pArr:PTR DWORD,
    count:DWORD

    mov ecx, count
    cmp ecx, 0                   ; base case: 0 elements -> sum = 0
    je BaseCase

    dec ecx
    mov esi, pArr
    add esi, 4                   ; point to next DWORD element
    INVOKE ArraySumRec, esi, ecx ; EAX = sum of rest of array

    mov esi, pArr
    add eax, [esi]               ; EAX = current element + rest
    ret

BaseCase:
    mov eax, 0
    ret
ArraySumRec ENDP
END main
