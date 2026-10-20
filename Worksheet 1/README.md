Task 1 -  Adding two integers together.

How the code works:

The program stores two different variables in the memory, the program then loads the first integer into the EAX, adds the second integer and then displays the results using print_int.

Source Code:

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
    mov eax, [integer1]
    add eax, [integer2]
    mov [result], eax
    call print_int
    call print_nl
    popa
    mov eax, 0
    ret

Test Results:

The Program ran successfully. The expected result was 21.

![alt text](Adding two integers together.png)
