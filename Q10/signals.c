#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <signal.h>

// Signal handler function
void handle_sigint(int sig) {
    printf("\nCaught SIGINT (Ctrl+C).\n");
    printf("Signal number: %d\n", sig);
    printf("Program will continue running...\n");
}

int main() {
    // Register signal handler
    signal(SIGINT, handle_sigint);

    printf("Process ID: %d\n", getpid());
    printf("Press Ctrl+C to trigger SIGINT.\n");

    while (1) {
        sleep(1);  // Keep program running
    }

    return 0;
}