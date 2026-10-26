%include "asm_io.inc"

segment .data
    msg_name db "Enter your name: ", 0
    msg_count db "How many times (51-99)? ", 0
    msg_welcome db "Welcome, ", 0
    msg_error db "Error: enter a number from 51 to 99.", 0

segment .bss
    name resb 100
    count resd 1

segment .text
global asm_main

asm_main:
    pusha

    ; Ask for the user's name
    mov eax, msg_name
    call print_string

    ; Read characters until Enter is pressed
    mov edi, name
    xor ecx, ecx

read_name:
    call read_char
    cmp eax, 10
    je finish_name
    cmp eax, 13
    je finish_name
    cmp ecx, 99
    jge read_name
    mov [edi + ecx], al
    inc ecx
    jmp read_name

finish_name:
    mov byte [edi + ecx], 0

    ; Ask for the repetition count
    mov eax, msg_count
    call print_string
    call read_int
    mov [count], eax

    ; Accept only numbers greater than 50 and less than 100
    cmp eax, 50
    jle invalid_count
    cmp eax, 100
    jge invalid_count

    mov ebx, [count]

welcome_loop:
    mov eax, msg_welcome
    call print_string
    mov eax, name
    call print_string
    call print_nl

    dec ebx
    jnz welcome_loop
    jmp finished

invalid_count:
    mov eax, msg_error
    call print_string
    call print_nl

finished:
    popa
    mov eax, 0
    ret
