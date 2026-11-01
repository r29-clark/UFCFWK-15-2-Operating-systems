%include "asm_io.inc"

segment .data
    msg_result db "The sum of numbers 1 to 100 is: ", 0

segment .bss
    array resd 100
    total resd 1

segment .text
global asm_main

asm_main:
    pusha

    ; Initialise the array with the numbers provided
    mov ecx, 100
    mov esi, 0
    mov eax, 1

fill_array:
    mov [array + esi*4], eax
    inc eax
    inc esi
    loop fill_array

    ; add the array together
    mov ecx, 100
    mov esi, 0
    xor ebx, ebx

sum_array:
    add ebx, [array + esi*4]
    inc esi
    loop sum_array

    ; Store the number
    mov [total], ebx

    ; Display the result of the program
    mov eax, msg_result
    call print_string

    mov eax, [total]
    call print_int
    call print_nl

    popa
    mov eax, 0
    ret