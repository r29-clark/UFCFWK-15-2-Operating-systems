
%include "asm_io.inc"

segment .data
    msg1 db "Enter a number: ", 0 ; Creates messages, 0 marks the end of the string
    msg2 db "The sum of ", 0
    msg3 db " and ", 0
    msg4 db " is: ", 0

segment .bss ; Reserves the memory for values without initial values
    integer1 resd 1 ; creates space for the first integer
    integer2 resd 1 ; creates a space for the second integer
    result   resd 1 ; space for the sum

segment .text ; Tells the program that these are the actual program functions
global asm_main

asm_main:
    pusha

    ; Ask for the first integer
    mov eax, msg1 ; loads the address of the first message to the EAX
    call print_string ;displays the message for user interaction
    call read_int  ;stores the integer into the EAX
    mov [integer1], eax 

    ; Ask for the second integer
    mov eax, msg1
    call print_string
    call read_int
    mov [integer2], eax

    ; Calculate the sum
    mov eax, [integer1]
    add eax, [integer2]
    mov [result], eax

    ; Print the result
    mov eax, msg2
    call print_string

    mov eax, [integer1]
    call print_int

    mov eax, msg3
    call print_string

    mov eax, [integer2]
    call print_int

    mov eax, msg4
    call print_string

    mov eax, [result]
    call print_int
    call print_nl

    popa
    mov eax, 0
    ret
