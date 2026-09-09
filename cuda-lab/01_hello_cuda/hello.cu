#include <cstdio>
#include <cuda_runtime.h>

// A CUDA kernel: runs on the GPU, once per launched thread.
// __global__ means "callable from the host (CPU), executes on the device (GPU)".
__global__ void hello_kernel() {
    int tid = threadIdx.x;   // this thread's index within its block
    int bid = blockIdx.x;    // this block's index within the grid
    printf("Hello from GPU  block %d  thread %d\n", bid, tid);
}

int main() {
    // Show which GPU we are running on.
    cudaDeviceProp prop;
    cudaGetDeviceProperties(&prop, 0);
    printf("GPU: %s  (compute capability %d.%d, %d SMs)\n\n",
           prop.name, prop.major, prop.minor, prop.multiProcessorCount);

    // Launch the kernel: 2 blocks x 4 threads = 8 GPU threads total.
    hello_kernel<<<2, 4>>>();

    // The kernel launch is asynchronous; wait for the GPU to finish.
    cudaDeviceSynchronize();

    // Always check for errors.
    cudaError_t err = cudaGetLastError();
    if (err != cudaSuccess) {
        printf("CUDA error: %s\n", cudaGetErrorString(err));
        return 1;
    }

    printf("\nDone (from CPU).\n");
    return 0;
}
