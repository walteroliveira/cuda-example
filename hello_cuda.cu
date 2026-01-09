#include <cstdio>
#include <cuda_runtime.h>

__global__ void hello() {
    printf("Hello CUDA from GPU\n");
}

int main() {
    hello<<<1,1>>>();
    cudaDeviceSynchronize();   // ← REQUIRED
    return 0;
}
