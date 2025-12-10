; task2_range_sum.asm – sum array[low..high] with validation
; Array contains 1..100 as in task2_array_sum.

%include "asm_io.inc"

segment .data
    ask_low_msg   db "Enter low (1..100): ", 0
    ask_high_msg  db "Enter high (1..100): ", 0
    invalid_range db "Invalid range!", 0
    result_msg    db "Sum for range = ", 0

segment .bss
    array  resd 100
    low    resd 1
    high   resd 1
    sum    resd 1

segment .text
    global asm_main

asm_main:
    enter 0, 0
    pusha

    ; ------------------------------------
    ; 1) Initialise array[i] = i + 1, i=0..99
    ; ------------------------------------
    mov     ecx, 100        ; 100 elements
    mov     eax, 1          ; current value
    mov     edi, array      ; pointer to start

init_loop:
    mov     [edi], eax
    add     edi, 4
    inc     eax
    loop    init_loop

    ; ------------------------------------
    ; 2) Ask user for low and high
    ; ------------------------------------
    mov     eax, ask_low_msg
    call    print_string
    call    read_int
    mov     [low], eax

    mov     eax, ask_high_msg
    call    print_string
    call    read_int
    mov     [high], eax

    ; ------------------------------------
    ; 3) Validate: 1 <= low <= high <= 100
    ; ------------------------------------
    mov     eax, [low]
    mov     ebx, [high]

    ; check low in [1,100]
    cmp     eax, 1
    jl      invalid
    cmp     eax, 100
    jg      invalid

    ; check high in [1,100]
    cmp     ebx, 1
    jl      invalid
    cmp     ebx, 100
    jg      invalid

    ; check low <= high
    cmp     eax, ebx
    jg      invalid

    ; ------------------------------------
    ; 4) Sum array[low..high]
    ; array is 0-based, user gives 1..100, so offset by (index-1)*4
    ; ------------------------------------
    ; EAX = low, EBX = high
    mov     eax, [low]
    mov     ebx, [high]

    ; compute number of elements: n = high - low + 1
    mov     ecx, ebx
    sub     ecx, eax
    inc     ecx              ; ECX = n (loop counter)

    ; compute starting address: array + (low-1)*4
    dec     eax              ; low - 1
    mov     edx, 4
    imul    eax, edx         ; (low-1)*4
    lea     edi, [array + eax] ; EDI points to first element in range

    xor     eax, eax         ; EAX = 0 (sum accumulator)

sum_loop:
    add     eax, [edi]
    add     edi, 4
    loop    sum_loop

    mov     [sum], eax
    jmp     print_result

invalid:
    mov     eax, invalid_range
    call    print_string
    call    print_nl
    jmp     end_program

print_result:
    mov     eax, result_msg
    call    print_string

    mov     eax, [sum]
    call    print_int
    call    print_nl

end_program:
    mov     eax, 0
    popa
    leave
    ret
