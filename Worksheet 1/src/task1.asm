
%include "asm_io.inc"

segment .data
    integer1 dd 15       ; first integer
    integer2 dd 6        ; second integer

segment .bss
    result resd 1        ; space for result

segment .text
global asm_main

asm_main:
    pusha
    mov eax, [integer1] ; loads the first integer into the EAX
    add eax, [integer2] ; loads the second integer into the EAX
    mov [result], eax ; Store the result in the memory
    call print_int ; Print the result
    call print_nl
    popa
    mov eax, 0
    ret
