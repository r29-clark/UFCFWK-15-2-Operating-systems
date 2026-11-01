%include "asm_io.inc"

segment .data
    msg_start db "Enter starting number (1-100): ", 0
    msg_end db "Enter ending number (1-100): ", 0
    msg_result db "The sum of your selected range is: ", 0
    msg_error db "Error: invalid range. Enter numbers between 1 and 100, with the start no greater than the end.", 0

segment .bss
    array resd 100
    start_num resd 1
    end_num resd 1
    total resd 1

segment .text
global asm_main

asm_main:
    pusha

    ; Initialise the array with numbers 1 to 100
    mov ecx, 100
    mov esi, 0
    mov eax, 1

fill_array:
    mov [array + esi*4], eax
    inc eax
    inc esi
    loop fill_array

    ; Ask the user for the starting number
    mov eax, msg_start
    call print_string
    call read_int
    mov [start_num], eax

    ; Ask the user for the ending number
    mov eax, msg_end
    call print_string
    call read_int
    mov [end_num], eax

    ; Check that the starting number is valid
    mov eax, [start_num]
    cmp eax, 1
    jl invalid_range
    cmp eax, 100
    jg invalid_range

    ; Check that the ending number is valid
    mov eax, [end_num]
    cmp eax, 1
    jl invalid_range
    cmp eax, 100
    jg invalid_range

    ; Check that the ending number is not smaller than the start
    mov eax, [start_num]
    cmp eax, [end_num]
    jg invalid_range

    ; Calculate the number of elements to add
    mov ecx, [end_num]
    sub ecx, [start_num]
    inc ecx

    ; Set the starting array position
    mov esi, [start_num]
    dec esi

    ; Add the selected array elements
    xor ebx, ebx

sum_array:
    add ebx, [array + esi*4]
    inc esi
    loop sum_array

    ; Store the final total
    mov [total], ebx

    ; Display the result
    mov eax, msg_result
    call print_string

    mov eax, [total]
    call print_int
    call print_nl

    jmp finished

invalid_range:
    mov eax, msg_error
    call print_string
    call print_nl

finished:
    popa
    mov eax, 0
    ret