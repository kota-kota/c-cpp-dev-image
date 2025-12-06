# c-cpp-dev-image

## Overview

This Docker image provides a consistent C/C++ development environment that does not depend on the host system.

Included in this image:

- Base: `ubuntu:24.04`
- Compilers: `gcc`, `clang`
- Build / test tools: `cmake`, `ninja-build`, `googletest`
- Debug / analysis tools: `gdb`, `clang-format`, `clang-tidy`
- Android NDK: `Android NDK r27d` extracted to `/opt/android-sdk`

With this image you can perform native C/C++ builds, run static analysis and formatting, debug with `gdb`, and build projects that use the Android NDK from inside the container.

## Usage

### Build

Build the image from the `Dockerfile` in this repository:

```bash
# latest tag
docker build . --file Dockerfile --tag c-cpp-dev:latest

# date-tagged example
docker build . --file Dockerfile --tag c-cpp-dev:$(date +"%Y%m%d")
```

### Run the container

Run the image with your current working directory mounted and using the host user's UID/GID:

```bash
docker run -it --rm -v "$PWD":/workspace -w /workspace --user $(id -u):$(id -g) c-cpp-dev:latest bash
```
