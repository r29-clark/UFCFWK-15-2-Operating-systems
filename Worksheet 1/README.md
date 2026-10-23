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

Task 1_2 - Specifying two integers and adding them together.

How the code works:

The code first defines the messages to ask the user to enter numbers, the program then reserves the memory for the numbers. The program starts, asks for the first integer and then asks for the second integer, the program then calculates the sum. Once the calculation is complete the program prints the result.

Source Code:


%include "asm_io.inc"

segment .data
    msg1 db "Enter a number: ", 0
    msg2 db "The sum of ", 0
    msg3 db " and ", 0
    msg4 db " is: ", 0

segment .bss
    integer1 resd 1
    integer2 resd 1
    result   resd 1

segment .text
global asm_main

asm_main:
    pusha

    ; Ask for the first integer
    mov eax, msg1
    call print_string
    call read_int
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

    ; Print the calculation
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

Test Results:

The program ran successfully, the expected result was 10 from storing the two integers as 5.

![alt text](PrintingTheResultOfTwoIntegers.png)