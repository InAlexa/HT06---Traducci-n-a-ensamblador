SECTION .data
    newline db 0Ah
    msg_1 db '123', 0
    msg_2 db '456', 0

SECTION .text
global _start

_start:

    mov eax, msg_1
    call strLen
    mov edx, eax
    mov ecx, msg_1
    mov ebx, 1
    mov eax, 4
    int 80h

    mov eax, msg_2
    call strLen
    mov edx, eax
    mov ecx, msg_2
    mov ebx, 1
    mov eax, 4
    int 80h
    mov edx, 1
    mov ecx, newline
    mov ebx, 1
    mov eax, 4
    int 80h

    mov ebx, 0
    mov eax, 1
    int 80h

strLen:
    push ebx
    mov ebx, eax
    mov eax, ebx
SigChar:
    cmp byte [eax], 0
    jz finConteo
    inc eax
    jmp SigChar
finConteo:
    sub eax, ebx
    pop ebx
    ret
