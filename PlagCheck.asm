INCLUDE Irvine32.inc

CompareWord PROTO,
    pW1:PTR BYTE,
    pW2:PTR BYTE

NextWord PROTO,
    pStr:PTR BYTE

CheckPlagiarism PROTO,
    pSample:PTR BYTE,
    pTest:PTR BYTE

.data
sampleDoc BYTE "assembly language is fun and very powerful for systems programming", 0

testDoc1  BYTE "learning c plus plus is different from web development", 0
testDoc2  BYTE "many students say assembly language is fun in the lab", 0
testDoc3  BYTE "assembly language helps us understand cpu registers and memory", 0
testDoc4  BYTE "today we practiced writing very powerful for systems code", 0
testDoc5  BYTE "computer organization and assembly language is useful", 0

testDocs  DWORD OFFSET testDoc1, OFFSET testDoc2, OFFSET testDoc3, OFFSET testDoc4, OFFSET testDoc5

docMsg   BYTE "Document ", 0
colonMsg BYTE ": ", 0
plagMsg  BYTE "Plagiarism detected (3 consecutive matching words).", 0
cleanMsg BYTE "No plagiarism detected.", 0

.code
main PROC
    mov esi, OFFSET testDocs        ; pointer to array of document pointers
    mov ecx, LENGTHOF testDocs      ; 5 test documents
    mov ebx, 1                      ; document number (1..5)

DocLoop:
    mov edx, OFFSET docMsg
    call WriteString
    mov eax, ebx
    call WriteDec
    mov edx, OFFSET colonMsg
    call WriteString

    mov edi, [esi]                  ; load pointer to current test document
    INVOKE CheckPlagiarism, ADDR sampleDoc, edi

    cmp eax, 1
    je  FoundPlagiarism
    mov edx, OFFSET cleanMsg
    jmp PrintResult

FoundPlagiarism:
    mov edx, OFFSET plagMsg

PrintResult:
    call WriteString
    call Crlf

    add esi, TYPE DWORD             ; next document pointer (+4 bytes)
    inc ebx
    loop DocLoop

    exit
main ENDP

;---------------------------------------------------------------
; CompareWord
; Compares two words starting at pW1 and pW2 until ' ' or 0.
; Returns: EAX = 1 if equal, 0 otherwise.
;---------------------------------------------------------------
CompareWord PROC USES ebx esi edi,
    pW1:PTR BYTE,
    pW2:PTR BYTE

    mov esi, pW1
    mov edi, pW2

CW_Loop:
    mov al, [esi]
    mov bl, [edi]

    cmp al, 0
    je  CW_W1End
    cmp al, ' '
    je  CW_W1End

    cmp al, bl                      ; word 1 has not ended; chars must match
    jne CW_NoMatch

    inc esi
    inc edi
    jmp CW_Loop

CW_W1End:
    cmp bl, 0                       ; word 2 must also end at ' ' or 0
    je  CW_Match
    cmp bl, ' '
    je  CW_Match

CW_NoMatch:
    mov eax, 0
    jmp CW_Done

CW_Match:
    mov eax, 1

CW_Done:
    ret
CompareWord ENDP

;---------------------------------------------------------------
; NextWord
; Advances past the current word and any following spaces.
; Returns: EAX = pointer to start of next word, or 0 at end.
;---------------------------------------------------------------
NextWord PROC USES esi,
    pStr:PTR BYTE

    mov esi, pStr

NW_SkipWord:
    mov al, [esi]
    cmp al, 0
    je  NW_EndOfStr
    cmp al, ' '
    je  NW_SkipSpaces
    inc esi
    jmp NW_SkipWord

NW_SkipSpaces:
    mov al, [esi]
    cmp al, 0
    je  NW_EndOfStr
    cmp al, ' '
    jne NW_Found
    inc esi
    jmp NW_SkipSpaces

NW_Found:
    mov eax, esi
    jmp NW_Done

NW_EndOfStr:
    mov eax, 0

NW_Done:
    ret
NextWord ENDP

;---------------------------------------------------------------
; CheckPlagiarism
; Checks whether pSample and pTest share any 3 consecutive words.
; Stops when a match is found or the end of either doc is reached.
; Returns: EAX = 1 if plagiarism detected, 0 otherwise.
;---------------------------------------------------------------
CheckPlagiarism PROC USES ebx ecx esi edi,
    pSample:PTR BYTE,
    pTest:PTR BYTE

    LOCAL curS:PTR BYTE             ; current starting word in sample
    LOCAL curT:PTR BYTE             ; current starting word in test
    LOCAL tmpS:PTR BYTE             ; 3-word comparison cursor in sample
    LOCAL tmpT:PTR BYTE             ; 3-word comparison cursor in test

    ; Skip any leading spaces in sample
    mov esi, pSample
CP_TrimS:
    cmp BYTE PTR [esi], ' '
    jne CP_TrimSDone
    inc esi
    jmp CP_TrimS
CP_TrimSDone:
    cmp BYTE PTR [esi], 0
    je  CP_NotFound                 ; empty sample document
    mov curS, esi

CP_OuterLoop:
    ; Skip any leading spaces in test document
    mov edi, pTest
CP_TrimT:
    cmp BYTE PTR [edi], ' '
    jne CP_TrimTDone
    inc edi
    jmp CP_TrimT
CP_TrimTDone:
    cmp BYTE PTR [edi], 0
    je  CP_NotFound                 ; empty test document
    mov curT, edi

CP_InnerLoop:
    mov eax, curS
    mov tmpS, eax
    mov eax, curT
    mov tmpT, eax
    mov ecx, 0                      ; consecutive matching word counter

CP_Match3:
    INVOKE CompareWord, tmpS, tmpT
    cmp eax, 1
    jne CP_NextTest                 ; mismatch -> shift test starting word

    inc ecx
    cmp ecx, 3
    je  CP_Found                    ; 3 consecutive words matched!

    INVOKE NextWord, tmpS
    cmp eax, 0
    je  CP_NotFound                 ; < 3 words remain in sample; stop all checks
    mov tmpS, eax

    INVOKE NextWord, tmpT
    cmp eax, 0
    je  CP_NextSample               ; < 3 words remain in test; move curS forward
    mov tmpT, eax

    jmp CP_Match3

CP_NextTest:
    INVOKE NextWord, curT
    cmp eax, 0
    je  CP_NextSample               ; end of test doc reached for this curS
    mov curT, eax
    jmp CP_InnerLoop

CP_NextSample:
    INVOKE NextWord, curS
    cmp eax, 0
    je  CP_NotFound                 ; end of sample doc reached
    mov curS, eax
    jmp CP_OuterLoop

CP_Found:
    mov eax, 1
    jmp CP_Done

CP_NotFound:
    mov eax, 0

CP_Done:
    ret
CheckPlagiarism ENDP

END main
