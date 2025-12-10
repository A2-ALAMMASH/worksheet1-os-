; task2_array_sum.asm – initialise array 1..100 and sum it

%include "asm_io.inc"

segment .data
    result_msg db "Sum of 1..100 = ", 0

segment .bss
    array  resd 100
    sum    resd 1

segment .text
    global asm_main

asm_main:
    enter 0, 0
    pusha

    ; ------------------------------------
    ; 1) Initialise array[i] = i + 1
    ; ------------------------------------
    mov     ecx, 100        ; loop counter = 100 elements
    mov     eax, 1          ; current value to store (1..100)
    mov     edi, array      ; pointer to start of array

init_loop:
    mov     [edi], eax      ; store eax into array
    add     edi, 4          ; move to next int (4 bytes)
    inc     eax             ; next value
    loop    init_loop       ; ecx-- and jump if ecx != 0

    ; ------------------------------------
    ; 2) Sum all elements of array
    ; ------------------------------------
    mov     ecx, 100        ; 100 elements again
    mov     edi, array      ; reset pointer to start
    xor     eax, eax        ; eax = 0 (accumulator)

sum_loop:
    add     eax, [edi]      ; add current element to sum
    add     edi, 4          ; move to next element
    loop    sum_loop        ; ecx-- and repeat if not zero

    mov     [sum], eax      ; store final sum

    ; ------------------------------------
    ; 3) Print result
    ; ------------------------------------
    mov     eax, result_msg
    call    print_string

    mov     eax, [sum]
    call    print_int
    call    print_nl

    ; return 0
    mov     eax, 0
    popa
    leave
    ret
