; task2_name_loop.asm – ask for name and repeat count, validate 50 < n < 100,
; then print "Welcome, <name>" n times or print an error message.

%include "asm_io.inc"

segment .data
    ask_name       db "Enter your name: ", 0
    ask_count      db "How many times (between 51 and 99): ", 0
    too_small_msg  db "Number too small!", 0
    too_large_msg  db "Number too large!", 0
    welcome_prefix db "Welcome, ", 0

segment .bss
    name_buffer    resb 64      ; buffer for name (max 63 chars + null)
    repeat_count   resd 1

segment .text
    global asm_main

asm_main:
    enter 0, 0
    pusha

    ; ------------------------------------
    ; 1) Ask for and read the user's name
    ; ------------------------------------
    mov     eax, ask_name
    call    print_string

    mov     edi, name_buffer     ; EDI points to start of buffer

read_name_loop:
    call    read_char            ; character in AL (EAX)
    cmp     al, 10               ; newline? (ASCII 10 = '\n')
    je      end_name_input

    ; optional: stop if buffer is full (leave room for null terminator)
    cmp     edi, name_buffer + 63
    jae     end_name_input

    mov     [edi], al            ; store character
    inc     edi
    jmp     read_name_loop

end_name_input:
    mov     byte [edi], 0        ; null-terminate the string

    ; ------------------------------------
    ; 2) Ask for repeat count
    ; ------------------------------------
    mov     eax, ask_count
    call    print_string

    call    read_int             ; result in EAX
    mov     [repeat_count], eax

    ; ------------------------------------
    ; 3) Check 50 < count < 100
    ; ------------------------------------
    mov     eax, [repeat_count]

    cmp     eax, 50
    jle     too_small            ; count <= 50

    cmp     eax, 100
    jge     too_large            ; count >= 100

    ; ------------------------------------
    ; 4) Valid – print welcome message count times
    ; ------------------------------------
    mov     ecx, [repeat_count]  ; loop counter

welcome_loop:
    mov     eax, welcome_prefix
    call    print_string

    mov     eax, name_buffer
    call    print_string

    call    print_nl

    loop    welcome_loop
    jmp     end_program

too_small:
    mov     eax, too_small_msg
    call    print_string
    call    print_nl
    jmp     end_program

too_large:
    mov     eax, too_large_msg
    call    print_string
    call    print_nl

end_program:
    mov     eax, 0
    popa
    leave
    ret
