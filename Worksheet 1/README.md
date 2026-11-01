Task 1 -  Adding two integers together.

How the code works:

The program stores two integers in memory. It loads the first integer into the EAX register, adds the second integer to it and stores the result in memory. The program then displays the calculated answer using the print_int function.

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

Task 1.2 - Specifying two integers and adding them together.

How the code works:

The code defines messages that will be displayed to the user and reserves the memory for the integers, it then asks the user to enter the first integer and then the second integer. The read_int function reads the numbers and stores them in memory.

Once both numbers have been entered the program loads the integers into the EAX, the result is then stored in memory and displayed.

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

Input validation: The program uses the cmp to check that the number entered is within the range of 51 to 99, if the number is not in the range then the program jumps to the invalid count section to display an error.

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

Task 2.2 - Finding the sum of an array

How the code works:

The program creates an array which has 100 different integer elements. the program then uses a loop to initialise. A second loop accesses the numbers and adds them together while storing them into the EBX register. Once all the elements of the array have been added, the result is stored in the memory and printed using the print_int function.

Expected Result: 

The program is expected to output:

The sum of numbers 1 to 100 is: 5050

Source Code:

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

Evidence:

![alt text](summinganarray.png)

Task 2.3 - Finding the sum of a selected range from an array

How the code works:

The program creates an array containing the 100 integers similar to task 2.2, The user is then asked to enter a number that is within the range. Once the input has been accepted the program begins calculating the elements that need to be added. the loop then begins to access the selcted elements and adds them together which is stored in the ebx register.

The program then displays the sum using print_int. If the user enters an incorrect number thats outside of the range an error message will be displayed.

Testing:

The program was tested using these different ranges:
Numbers from 10 to 20 print the result of 165.
Numbers 1 to 100 to produce a result of 5050.
Some form of invalid range.
A number outside the permitted range.

Evidence:

![alt text](165.png)
![alt text](1-100.png)
![alt text](invalid.png)
![alt text](permitted.png)

Task 3 - Makefile

How the MakeFile works: 

The Makefile automates the process of compiling and linking the assembly programs. It contains separate targets for building each executable program from Tasks 1 and 2. The default all target allows all programs to be built using a single make command, rather than having to manually enter the compilation commands for each program.

![alt text](task3.png)