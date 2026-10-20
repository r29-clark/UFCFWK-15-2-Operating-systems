#include <stdio.h>

int main(void)
{
    FILE *file;
//This creates a file pointer.
    int number;
    int sum = 0;

    file = fopen("foo.txt", "r");
//This opens the file "foo.txt" the "r" means read-only.
    if (file == NULL)
    {
        printf("Could not open file.\n");
        return 1;
    }
//Checks whether the file has been opened successfully.
    while (fscanf(file, "%d", &number) == 1)
//fscanf reads the data from the file, %d means its looking for an integer and &number is the address where the integer will be stored.
    {
        sum += number;
//basically means sum = sum + Number.
    }

    fclose(file);
//Closes the file.
    printf("Sum = %d\n", sum);

    return 0;
}