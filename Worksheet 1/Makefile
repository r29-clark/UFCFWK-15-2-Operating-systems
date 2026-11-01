all: task1 task1_2 task2_1 task2_2 task2_3

src/driver.o: src/driver.c
	gcc -m32 -c src/driver.c -o src/driver.o

src/asm_io.o: src/asm_io.asm
	nasm -f elf src/asm_io.asm -o src/asm_io.o

src/%.o: src/%.asm
	nasm -I src/ -f elf $< -o $@

task1: src/driver.o src/task1.o src/asm_io.o
	gcc -m32 src/driver.o src/task1.o src/asm_io.o -o task1

task1_2: src/driver.o src/task1_2.o src/asm_io.o
	gcc -m32 src/driver.o src/task1_2.o src/asm_io.o -o task1_2

task2_1: src/driver.o src/task2_1.o src/asm_io.o
	gcc -m32 src/driver.o src/task2_1.o src/asm_io.o -o task2_1

task2_2: src/driver.o src/task2_2.o src/asm_io.o
	gcc -m32 src/driver.o src/task2_2.o src/asm_io.o -o task2_2

task2_3: src/driver.o src/task2_3.o src/asm_io.o
	gcc -m32 src/driver.o src/task2_3.o src/asm_io.o -o task2_3

clean:
	rm -f src/*.o task1 task1_2 task2_1 task2_2 task2_3

.PHONY: all clean