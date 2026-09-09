NVCC ?= nvcc
# Jetson Orin Nano is Ampere → compute capability 8.7 (sm_87).
# Change ARCH for other GPUs, or drop it to use nvcc's default.
ARCH ?= -arch=sm_87

hello: hello.cu
	$(NVCC) $(ARCH) -o hello hello.cu

run: hello
	./hello

clean:
	rm -f hello
