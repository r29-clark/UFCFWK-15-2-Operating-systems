
%include "asm_io.inc" ;Intergrates the I/O

segment .data ; Tells the assembler that the data has been given an initial value.
    integer1 dd 15       ; Creates a variable called integer1
    integer2 dd 6        ; Creates a variable called integer2

segment .bss ;Reserve the memory for the variables
    result resd 1        ; Reserves space for result

segment .text ; Defines the section containing the instructions
global asm_main ; Makes asm_main accessible to the C driver
; start of the assembly function
asm_main:
    pusha ; Saves the register values
    mov eax, [integer1] ; loads the first integer into the EAX
    add eax, [integer2] ; loads the second integer into the EAX
    mov [result], eax ; Store the result in the memory
    call print_int ; Print the result
    call print_nl
    popa
    mov eax, 0
    ret
