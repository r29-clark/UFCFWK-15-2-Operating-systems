Task 1.1 -  Adding two integers together.

How the code works:

The program stores two integers in memory. It loads the first integer into the EAX register, adds the second integer to it and stores the result in memory. The program then displays the calculated answer using the print_int function.

The driver.c file contains the function that calls the asm_main function in the assembly program. nasm is used to assemble the assembly files into object files and GCC is used to compile the C driver and link the objects together. the m-32 option is used to produce a 32-bit executable file.

code snippet:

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

![alt text](Worksheet%201/Adding%20two%20integers%20together.png)

Task 1.2 - Specifying two integers and adding them together.

How the code works:

The code defines messages that will be displayed to the user and reserves the memory for the integers, it then asks the user to enter the first integer and then the second integer. The read_int function reads the numbers and stores them in memory.

Once both numbers have been entered the program loads the integers into the EAX, the result is then stored in memory and displayed.

The read_int function stores the integer entered by the user in the EAX register which is then moved into the reserved location so that it can be accessed later.

Code Snippet:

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

    mov eax, [result]
    call print_int
    call print_nl

    popa
    mov eax, 0
    ret

Test Results:

The program ran successfully, the expected result was 10 from storing the two integers as 5.

![alt text](Worksheet%201/PrintingTheResultOfTwoIntegers.png)

Task 2.1 - Welcome Message Program

How the code works: 
The program first displays the prompt to ask the user to enter their name, it uses the read_char function to read the name one character at a time. The characters are stored in the memory and a null terminator is added to the end of the name.

The program asks the user to enter a number for the amount of times that a message should be displayed. The read_int function reads the integer that is entered by the user which is stored in the memory allocation.

Input validation: The program uses the cmp to check that the number entered is within the range of 51 to 99, if the number is not in the range then the program jumps to the invalid count section to display an error.

The EBX register stores the number of times the welcome message needs to be displayed, the dec instruction decreased the value in the EBX by one and the jnz instruction repeats the loop until the counter reaches zero.

examples include:

cmp eax, 50

jle invalid count

The program displays the message and the users name and then uses dec to decrease the counter, the jnz instruction repeats the loop.

Code Snippet: 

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



Testing:

1. A value of 51 should display the welcome message 51 times.
2. 75 should display the message 75 times.
3. A value of 50 should display an error.
4. A value of 100 should display an error.

Evidence:

![alt text](Worksheet%201/51Messages.png)
![alt text](Worksheet%201/75Messages.png)
![alt text](Worksheet%201/50Messages.png)
![alt text](Worksheet%201/100Messages.png)

Task 2.2 - Finding the sum of an array

How the code works:

The program creates an array which has 100 different integer elements. the program then uses a loop to initialise. A second loop accesses the numbers and adds them together while storing them into the EBX register. Once all the elements of the array have been added, the result is stored in the memory and printed using the print_int function.

The ESI register is used to access each element of the array, ESI is multipled by 4 because each integer is 32 bits in size and takes up 4 bytes of memory, the ECX register is used to control the number of times the loop repeats itself, the EBX stores the running total of the integers.

Expected Result: 

The program is expected to output:

The sum of numbers 1 to 100 is: 5050

Code Snippets:

Initialising the array:

```asm
mov ecx, 100
mov esi, 0
mov eax, 1

fill_array:
    mov [array + esi*4], eax
    inc eax
    inc esi
    loop fill_array
```

Calculating the sum of the array:

```asm
mov ecx, 100
mov esi, 0
xor ebx, ebx

sum_array:
    add ebx, [array + esi*4]
    inc esi
    loop sum_array
```

Storing and displaying the result:

```asm
mov [total], ebx
mov eax, msg_result
call print_string
mov eax, [total]
call print_int
call print_nl
```


Evidence:

![alt text](Worksheet%201/summinganarray.png)

Task 2.3 - Finding the sum of a selected range from an array

How the code works:

The program creates an array containing the 100 integers similar to task 2.2, The user is then asked to enter a number that is within the range. Once the input has been accepted the program begins calculating the elements that need to be added. the loop then begins to access the selcted elements and adds them together which is stored in the ebx register.

The program then displays the sum using print_int. If the user enters an incorrect number thats outside of the range an error message will be displayed.

The program uses cmp instructions to check that both the starting and ending numbers are between 1 and 100, it also checks that the starting number is not greater than the ending number. if the conditions are not met the program jumps to invalid_range to display an error message. the ECX register stores the number of elements that need to be added. this is calculated by subtracting the starting number from the ending number and adding one.

The starting number is stored in the ESI register and decreased by one because the array starts at index 0. the EBX register stored the running total of selected integers

Code Snippet:

Reading the starting number:

```asm
mov eax, msg_start
call print_string
call read_int
mov [start_num], eax
```

Validating the starting and ending numbers:

```asm
mov eax, [start_num]
cmp eax, 1
jl invalid_range
cmp eax, 100
jg invalid_range

mov eax, [end_num]
cmp eax, 1
jl invalid_range
cmp eax, 100
jg invalid_range

mov eax, [start_num]
cmp eax, [end_num]
jg invalid_range
```

Calculating the number of elements and starting position:

```asm
mov ecx, [end_num]
sub ecx, [start_num]
inc ecx

mov esi, [start_num]
dec esi
```

Calculating the sum of the selected range:

```asm
xor ebx, ebx

sum_array:
    add ebx, [array + esi*4]
    inc esi
    loop sum_array
```

Testing:

The program was tested using these different ranges:
Numbers from 10 to 20 print the result of 165.
Numbers 1 to 100 to produce a result of 5050.
Some form of invalid range.
A number outside the permitted range.

Evidence:

![alt text](Worksheet%201/165.png)
![alt text](Worksheet%201/1-100.png)
![alt text](Worksheet%201/invalid.png)
![alt text](Worksheet%201/permitted.png)

Task 3 - Makefile

How the MakeFile works: 

The Makefile automates the process of compiling and linking the assembly programs. It contains separate targets for building each executable program from Tasks 1 and 2. The default all target allows all programs to be built using a single make command, rather than having to manually enter the compilation commands for each program.

The Makefile uses targets, prerequistes and recipes to control how each program is built, the targets specify what needs to be built, the prerequisites specify the files that are required and the reciped contain the commands that need to be executed. NASM is used to assemble the assembly files into object files. GCC is used to compile the C driver and link the object files together to create an executable program. The -m32 option is used to produce 32-bit executables.

The Makefile also contains a clean target which removes the object files and executable programs, allowing all the programs to be rebuilt from scratch.

Code Snippets:

Building all five executable programs using the default target:

```makefile
all: task1 task1_2 task2_1 task2_2 task2_3
```

Compiling the C driver:

```makefile
src/driver.o: src/driver.c
        gcc -m32 -c src/driver.c -o src/driver.o
```

Assembling the assembly files into object files:

```makefile
src/%.o: src/%.asm
        nasm -I src/ -f elf $< -o $@
```

Linking the object files to create an executable program:

```makefile
task1: src/driver.o src/task1.o src/asm_io.o
        gcc -m32 src/driver.o src/task1.o src/asm_io.o -o task1
```

Removing the compiled files and executable programs:

```makefile
clean:
        rm -f src/*.o task1 task1_2 task2_1 task2_2 task2_3
```

![alt text](Worksheet%201/task3.png)