#include <stdio.h>

int main(void)
{
    int n = 10;
//int n assigns the variable n to the number 10.
    int *ptr_to_n =&n;
//the * sign says that the pointer "ptr_to_n" is assigned to an integer and the & symbol assigns the pointer to n.
    *ptr_to_n = *ptr_to_n + 1;
// The first star symbol on this line of code tells the program to access the value and then increase the amount by 1.
    printf("n = %d\n", n);
//Prints N
    return 0;
//The two symbols to remember are &n which stores the address of n and the *ptr_to_n which stores the value at the address stored in ptr_to_n.
}
