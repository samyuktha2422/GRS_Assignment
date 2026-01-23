#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>

#define LOOP_COUNT 4000000 // according to the requirement

void cpu_worker() {
    volatile double value = 0;
    for (int a = 0; a < LOOP_COUNT; a++) {
        value += (a / 7) + (a * 0.3) * 5.5;
    }
}

void mem_worker() {
    int *arr = (int *)malloc(sizeof(int) * LOOP_COUNT);
    if (!arr) return;

    for (int b = 0; b < LOOP_COUNT; b++) {
        arr[b] = LOOP_COUNT - b;
    }
    for (int b = 0; b < LOOP_COUNT; b++) {
        arr[b] = arr[b] * 55;
    }
    free(arr);
}

void io_worker() {
    FILE *fp = fopen("temp_io.txt", "w+");
    if (!fp) return;

    for (int c = 0; c < LOOP_COUNT; c++) {
        fprintf(fp, "Line %d\n", c);
    }
    rewind(fp);
    char buffer[64];
    while (fgets(buffer, sizeof(buffer), fp) != NULL);

    fclose(fp);
}