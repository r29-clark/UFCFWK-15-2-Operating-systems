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

Task 2.1 - Welcome Message Program

How the code works: 
The program first displays the prompt to ask the user to enter their name, it uses the read_char function to read the name one character at a time. The characters are stored in the memory and a null terminator is added to the end of the name.

The program asks the user to enter a number for the amount of times that a message should be displayed. The read_int function reads the integer that is entered by the user which is stored in the memory allocation.

Input validation: The program uses the cmp instruction to make sure that the entered number does not exceed the maximum permitted messages.

examples include:

cmp eax, 50

jle invalid count

The program displays the message and the users name and then uses dec to decrease the counter, the jnz instruction repeats the loop.

Source Code: 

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


Testing:

1. A value of 51 should display the welcome message 51 times.
2. 75 should display the message 75 times.
3. A value of 50 should display an error.
4. A value of 100 should display an error.

Evidence:

![alt text](51Messages.png)
![alt text](75Messages.png)
![alt text](50Messages.png)
![alt text](100Messages.png)
