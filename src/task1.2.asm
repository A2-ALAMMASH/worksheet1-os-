%include "asm_io.inc"
extern print_int, print_string, print_nl, read_int
global asm_main

section .data
    msg1 db "Enter first integer: ", 0
    msg2 db "Enter second integer: ", 0
    msg3 db "The sum is: ", 0

section .bss
    num1    resd 1
    num2    resd 1

section .text

asm_main:
    enter 0, 0
    pusha

    ; read first integer
    mov eax, msg1
    call print_string
    call read_int
    mov [num1], eax

    ; read second integer
    mov eax, msg2
    call print_string
    call read_int
    mov [num2], eax

    ; compute sum
    mov eax, [num1]
    add eax, [num2]

    ; print result
    mov edx, eax        ; save sum
    mov eax, msg3
    call print_string
    mov eax, edx
    call print_int
    call print_nl

    mov eax, 0

    popa
    leave
    ret