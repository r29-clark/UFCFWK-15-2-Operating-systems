#include <stdio.h>

void swap(int *a, int *b)
//Creates a function called swap.
{
    int temp = *a;
//Creates a temporary Integer.

    *a = *b;
//Take the value pointed to by b and put it into the location pointed to by a.
    *b = temp;
//Now put the original value of x into y.
}

int main(void)
{
    int x = 10;
    int y = 20;
//Creates the values.

    printf("Before swap: x = %d, y = %d\n", x, y);

    swap(&x, &y);
//Call the function with the addresses of x and y.

    printf("After swap: x = %d, y = %d\n", x, y);

    return 0;
}