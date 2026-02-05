#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>

int main() {
    pid_t pid = fork();

    if (pid < 0) {
        printf("Fork failed.\n");
        return 1;
    }

    if (pid == 0) {
        // Child process
        printf("Child Process: PID = %d\n", getpid());
        printf("Child exiting...\n");
        exit(0);
    } else {
        // Parent process (does NOT wait)
        printf("Parent Process: PID = %d\n", getpid());
        printf("Child PID = %d\n", pid);
        printf("Parent sleeping for 30 seconds...\n");
        sleep(30);  // During this time, child becomes zombie
    }

    return 0;
}
