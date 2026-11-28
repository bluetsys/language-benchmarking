#define _POSIX_C_SOURCE 200809L
#include <inttypes.h>
#include <stdio.h>
#include <time.h>

int main()
{
    const int64_t block = INT64_C(1000000000000);
    int64_t add = 0, completed = 0;
    struct timespec start, end;
    if (clock_gettime(CLOCK_MONOTONIC, &start) != 0)
    {
        perror("clock_gettime");
        return 1;
    }
    for (int64_t index = 1; index <= 100000000; index++)
    {
        add += index;
        if (add >= block)
        {
            add -= block;
            completed += block;
        }
    }

    if (clock_gettime(CLOCK_MONOTONIC, &end) != 0)
    {
        perror("clock_gettime");
        return 1;
    }
    double elapsed = (end.tv_sec - start.tv_sec) +
                     (end.tv_nsec - start.tv_nsec) / 1e9;

    printf("==========================\r\n");
    printf("c - gcc\r\n");
    printf("%" PRId64 "\r\n", completed + add);
    printf("%.9f\r\n", elapsed);
}
