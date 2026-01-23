#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <pthread.h>
#include <unistd.h>

// Worker function declarations //
void cpu_worker();
void mem_worker();
void io_worker();

// Global variable to store selected workload //
static char selected_worker[10];

void* worker_thread(void *arg) {

    if (strcmp(selected_worker, "cpu") == 0) {
        cpu_worker();
    } else if (strcmp(selected_worker, "mem") == 0) {
        mem_worker();
    } else if (strcmp(selected_worker, "io") == 0) {
        io_worker();
    }
    return NULL;
}

int main(int argc, char *argv[]) {

    if (argc != 3) {
        fprintf(stderr,
                "Usage: %s [cpu | mem | io] <number_of_threads>\n",
                argv[0]);
        return 1;
    }

    int num_threads = atoi(argv[2]);
    strcpy(selected_worker, argv[1]);

    pthread_t thread_ids[num_threads];

    // Create worker threads //
    for (int i = 0; i < num_threads; i++) {
        pthread_create(&thread_ids[i], NULL, worker_thread, NULL);
    }
    // Wait for all threads to finish //
    for (int i = 0; i < num_threads; i++) {
        pthread_join(thread_ids[i], NULL);
    }
    return 0;
}