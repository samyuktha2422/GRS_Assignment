#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/wait.h>
#include <string.h>

// Worker function declarations //
void cpu_worker();
void mem_worker();
void io_worker();

//Selecting and running the required worker //
void execute_worker(const char *worker_type) {
    if (strcmp(worker_type, "cpu") == 0) {
        cpu_worker();
    } else if (strcmp(worker_type, "mem") == 0) {
        mem_worker();
    } else if (strcmp(worker_type, "io") == 0) {
        io_worker();
    }
}

int main(int argc, char *argv[]) {
    if (argc != 3) {
        fprintf(stderr,
                "Usage: %s [cpu | mem | io] <number_of_processes>\n",
                argv[0]);
        return 1;
    }

    int num_processes = atoi(argv[2]);

    for (int i = 0; i < num_processes; i++) {
        pid_t child_pid = fork();

        if (child_pid == 0) {
            execute_worker(argv[1]);
            exit(0);
        }
    }

    //Parent waits for all child processes //

    for (int i = 0; i < num_processes; i++) {
        wait(NULL);
    }

    return 0;
}