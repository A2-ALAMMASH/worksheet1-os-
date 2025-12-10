; task1.asm – adds two global integers and prints the result using asm_io

%include "asm_io.inc"

segment .data
    a   dd  15
    b   dd  6
    sum dd  0


segment .text
    global asm_main

asm_main:
    enter   0, 0
    pusha

    ; load a and b
    mov     eax, [a]
    add     eax, [b]

    ; store in sum
    mov     [sum], eax

    ; print result in EAX
    call    print_int
    call    print_nl

    ; return 0 in eax
    mov     eax, 0

    popa
    leave
    ret
