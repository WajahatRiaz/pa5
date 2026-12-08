/*
 * AI624 PA5 - Task 7.1: large-array copy bandwidth benchmark (STREAM "Copy" style).
 *
 * Copies a 1 GiB source array into a 1 GiB destination array, N_REPEAT times,
 * with T OpenMP threads (each thread copies its own contiguous slice).
 * Bandwidth counts BOTH the bytes read and the bytes written, as the assignment asks:
 *     GB/s = 2 * bytes / seconds
 *
 * Build:  gcc -O3 -march=native -fopenmp bandwidth.c -o bandwidth
 * Run:    OMP_PROC_BIND=close ./bandwidth 1      (1 thread)
 *         OMP_PROC_BIND=close ./bandwidth 2      (2 threads)
 * Output: one line per thread count: best and median GB/s over the repeats.
 */
#include <omp.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

#define BYTES   (1UL << 30)   /* 1 GiB per array (>= 1 GB required) */
#define N_REPEAT 10

static double now(void) {
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return ts.tv_sec + 1e-9 * ts.tv_nsec;
}

static int cmp(const void *a, const void *b) {
    double x = *(const double *)a, y = *(const double *)b;
    return (x > y) - (x < y);
}

int main(int argc, char **argv) {
    int threads = argc > 1 ? atoi(argv[1]) : 1;
    omp_set_num_threads(threads);
    char *src = aligned_alloc(4096, BYTES), *dst = aligned_alloc(4096, BYTES);
    if (!src || !dst) { fprintf(stderr, "allocation failed\n"); return 1; }

    /* First touch in parallel, so pages are mapped before timing (and on the right NUMA node). */
    #pragma omp parallel
    {
        int t = omp_get_thread_num(), n = omp_get_num_threads();
        size_t chunk = BYTES / n, off = t * chunk;
        memset(src + off, 1, chunk);
        memset(dst + off, 0, chunk);
    }

    double gbs[N_REPEAT];
    for (int r = 0; r < N_REPEAT; r++) {
        double t0 = now();
        #pragma omp parallel
        {
            int t = omp_get_thread_num(), n = omp_get_num_threads();
            size_t chunk = BYTES / n, off = t * chunk;
            memcpy(dst + off, src + off, chunk);   /* glibc uses wide/non-temporal stores */
        }
        double dt = now() - t0;
        gbs[r] = 2.0 * BYTES / dt / 1e9;          /* read + write */
    }
    volatile char sink = dst[BYTES - 1]; (void)sink;  /* keep the copy alive */
    qsort(gbs, N_REPEAT, sizeof(double), cmp);
    printf("threads=%d  bytes_per_array=%lu  best=%.2f GB/s  median=%.2f GB/s\n",
           threads, BYTES, gbs[N_REPEAT - 1], gbs[N_REPEAT / 2]);
    free(src); free(dst);
    return 0;
}
