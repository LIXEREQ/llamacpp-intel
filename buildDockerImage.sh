source build.env
source image.env

docker build \
    --build-arg IMAGE_TAG=${IMAGE_TAG} \
    --build-arg LLAMACPP_TAG=${LLAMACPP_TAG} \
    --build-arg COMPILER_THREADS=${COMPILER_THREADS} \
    --file Dockerfile \
    --no-cache \
    --tag llamacpp-intel:${VERSION}-${LLAMACPP_TAG}-${IMAGE_TAG}-${CURRENT_TIME}${ADDITIONAL} .
