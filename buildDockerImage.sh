source build.env
source image.env

docker build \
    --build-arg IMAGE_TAG=${IMAGE_TAG} \
    --build-arg LLAMACPP_TAG=${LLAMACPP_TAG} \
    --file Dockerfile \
    --tag llamacpp-intel:${VERSION}-${LLAMACPP_TAG}-${IMAGE_TAG}-${CURRENT_TIME}${ADDITIONAL} .
