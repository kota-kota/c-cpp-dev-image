# 1st stage: Download and extract Android NDK
FROM ubuntu:24.04 AS android-ndk

# Install required packages
RUN sed -i 's@archive.ubuntu.com@ftp.jaist.ac.jp/pub/Linux@g' /etc/apt/sources.list
RUN apt update -q \
    && apt install -y --no-install-recommends \
        ca-certificates \
        wget \
        unzip

# Donwload Android NDK
ENV ANDROID_HOME=/opt/android-sdk
ENV ANDROID_NDK=android-ndk-r27d-linux
RUN mkdir ${ANDROID_HOME} \
    && wget "https://dl.google.com/android/repository/${ANDROID_NDK}.zip" \
    && unzip -d ${ANDROID_HOME} ${ANDROID_NDK}.zip

# Final stage
FROM ubuntu:24.04

# Copy Android NDK from the first stage
ENV ANDROID_HOME=/opt/android-sdk
RUN mkdir ${ANDROID_HOME}
COPY --from=android-ndk ${ANDROID_HOME} ${ANDROID_HOME}

# Install required packages
RUN sed -i 's@archive.ubuntu.com@ftp.jaist.ac.jp/pub/Linux@g' /etc/apt/sources.list
RUN apt update -q \
    && apt install -y --no-install-recommends \
        git \
        gcc \
        clang \
        clang-format \
        clang-tidy \
        cmake \
        ninja-build \
        gdb \
        googletest \
    && apt clean \
    && rm -rf /var/lib/apt/lists/*
