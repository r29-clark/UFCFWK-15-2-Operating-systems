#include <stdio.h>

int compare_arrays(int *ptr1, int *ptr2, int length)
//Creates a function called compare arrays that returns an integer and takes three parameters.
{
    if (ptr1 == NULL || ptr2 == NULL)
//Opens the function and checks whether the pointer is null.
    {
        return 0;
    }

    for (int i = 0; i < length; i++)
//If the length is 3 then it runs three times.
    {
        if (*(ptr1 + i) != *(ptr2 + i))
//Ptr 1 moves through the first array and ptr 2 gets the value from the second array. != means is not equal to.
        {
            return 0;
        }
    }

    return 1;
}

int main(void)
{
    int array1[] = {10, 20, 30};
    int array2[] = {10, 20, 30};
//Arrays containing numbers.
    int result = compare_arrays(array1, array2, 3);
//Calls the function.
    printf("Result: %d\n", result);

    return 0;
}