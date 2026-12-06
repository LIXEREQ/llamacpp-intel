ARG IMAGE_TAG

FROM docker.io/intel/oneapi:${IMAGE_TAG}

WORKDIR /

ARG LLAMACPP_TAG

# Comment if something fails
RUN dnf update -y

# Clone llama.cpp
RUN wget https://github.com/ggml-org/llama.cpp/archive/refs/tags/${LLAMACPP_TAG}.tar.gz

# Extract llama.cpp
RUN tar -xf ${LLAMACPP_TAG}.tar.gz
RUN mv llama.cpp-${LLAMACPP_TAG} llama.cpp
#the reason to use nightly builds is that stable release have a different version tag pre and post extraction

# Build with intel SYCL support
ARG COMPILER_THREADS

WORKDIR /llama.cpp
RUN cmake -B build \
    -DGGML_SYCL=ON \
    -DCMAKE_C_COMPILER=icx \
    -DCMAKE_CXX_COMPILER=icpx \
    -DGGML_CUDA=OFF
RUN cmake --build build --config Release -j ${COMPILER_THREADS} ${ADDITIONAL_BUILD_ARGS}

WORKDIR /

RUN cp -fr /llama.cpp/build/bin /llamabins
RUN rm -fr /llama.cpp /${LLAMACPP_TAG}.tar.gz

ENV LD_LIBRARY_PATH=/llamabins:$LD_LIBRARY_PATH
ENTRYPOINT ["/llamabins/llama-server"]
