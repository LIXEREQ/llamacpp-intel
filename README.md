# llama.cpp on Intel GPUs

A tool to create a simple containerized build of [llama.cpp](https://github.com/ggml-org/llama.cpp) for Intel GPUs using SYCL and run it with custom configuration.

## Reasons to use

- **Cloud independence** — run models without any cloud dependency
- **Privacy** — if you don't want to share any data with hosting providers, or if you're working with confidential data
- **Cost efficiency in certain usecases**

## GPU Support

> **This project supports only Intel GPUs. If it gets any popularity I will make ROCm and/or Vulkan version, But if you want/need CUDA support you'll have to make your own project/fork**

## Quick Start

### 1. Edit `build.env` to select your Intel oneAPI image and llama.cpp version (HAS TO BE A NIGHTLY BUILD)

### 2. Configure the runtime variables and launch arguments in `runtime.env`

### 3. Run

#### Use docker-compose or "podman compose"

```bash
source build.env && podman compose --env-file runtime.env -f docker-compose.yml up -d
```

> [!NOTE]
> Preferably use `podman compose` (built-in), **not** `podman-compose`. The former uses the native Docker Compose plugin and handles variables correctly, while podman-compose requires modifying `docker-compose.yml`.

#### Building the image only

```bash
source build.env && podman build --build-arg IMAGE_TAG --build-arg LLAMACPP_TAG -f Dockerfile --network host -t [image name]:[image tag]
```
