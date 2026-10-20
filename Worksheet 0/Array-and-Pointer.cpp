#include <stdio.h>

int main(void)
{
    int numbers[3] = {10, 30, 2000};
//int creates an array, each element will contain an integer, the name of the array is [3] and it has three elements.
    int *ptr = numbers;
//Creates an integer called ptr.
    for (int i = 0; i < 3; i++)
//this creates a for loop, it has three parts, the initialisation, condition and the increment. it creates i and starts it at 0 in the index, and increases by 1 as long as its less than three.
    {
        printf("Value: %d, Address: %p\n", *(ptr + i), (void *)(ptr + i));
//this prints the information, %d prints the integer and %p Prints the pointer. ptr + i Provides the value of %d.
    }

    return 0;
}