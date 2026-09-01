ARG IMAGE_TAG

FROM docker.io/intel/oneapi:${IMAGE_TAG} AS builder

WORKDIR /

ARG LLAMACPP_TAG

# Update the base system of the image
#RUN dnf update -y
# Uncommenting might break building

# Clone llama.cpp
RUN wget https://github.com/ggml-org/llama.cpp/archive/refs/tags/${LLAMACPP_TAG}.tar.gz
# Extract llama.cpp
RUN tar -xf ${LLAMACPP_TAG}.tar.gz
RUN mv llama.cpp-${LLAMACPP_TAG} llama.cpp
# The reason to use nightly builds is that stable release have a different version tag pre and post extraction

# Build with Intel SYCL support
ARG COMPILER_THREADS

WORKDIR /llama.cpp
RUN cd /llama.cpp
RUN cmake -B build \
    -DGGML_SYCL=ON \
    -DCMAKE_C_COMPILER=icx \
    -DCMAKE_CXX_COMPILER=icpx \
    -DGGML_CUDA=OFF
RUN cmake --build build --config Release --target llama-server -j ${COMPILER_THREADS}

# ---- runtime stage ----

ARG IMAGE_TAG

FROM docker.io/intel/oneapi:${IMAGE_TAG}

WORKDIR /

# Update the base system of the image
#RUN dnf update -y
# Uncommenting might break building

COPY --from=builder /llama.cpp/build/bin /llamabins

ENV LD_LIBRARY_PATH=/llamabins:$LD_LIBRARY_PATH

ENTRYPOINT ["/llamabins/llama-server"]
