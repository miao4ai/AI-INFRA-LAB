# cuda-lab

> **Learning CUDA from first principles — write on the laptop, run on the Jetson.**

A hands-on lab for GPU programming with CUDA. Each numbered module builds on the
previous one, from a first kernel to tiled matrix multiply, reductions, streams,
and profiling.

## Workflow (important)

This laptop is Apple Silicon — **it has no NVIDIA GPU and cannot run CUDA**. So:

```
  edit on laptop  →  git push  →  (on Jetson) git pull  →  build & run on Jetson
```

The Jetson Orin Nano has the GPU + CUDA toolkit (via JetPack). All `nvcc`
compilation and execution happen there, over SSH.

```bash
# on the laptop
git add cuda-lab && git commit -m "..." && git push

# on the Jetson (ssh jetson)
cd ~/Documents/AI-INFRA-LAB && git pull
cd cuda-lab/01_hello_cuda && make run
```

## Structure

```
cuda-lab
├── 01_hello_cuda          First kernel, threads/blocks, device query
├── 02_thread_hierarchy    threadIdx / blockIdx / blockDim / gridDim, 1D/2D indexing
├── 03_vector_add          Classic C = A + B; host<->device memory, cudaMemcpy
├── 04_memory              Global / shared / constant memory, coalescing
├── 05_matrix_mul          Matrix multiply: naive → tiled (shared memory)
├── 06_reduction           Parallel reduction (sum), warp-level tricks
├── 07_streams             Streams, async copies, overlap compute & transfer
└── 08_profiling           Nsight / occupancy / measuring speedups
```

## Build

Each module has a `Makefile` (or `nvcc` one-liner). On the Jetson:

```bash
make          # compile
make run      # compile + run
make clean    # remove the binary
```

`nvcc hello.cu -arch=sm_87 -o hello` also works directly (sm_87 = Orin Ampere).

## Note

CUDA is a long-term / bonus track — the job-critical work is still the Jetson
drone-detection demo and the applications. Treat this like the C++ side track:
steady, a little at a time.
