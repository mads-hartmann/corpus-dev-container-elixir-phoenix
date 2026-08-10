FROM mcr.microsoft.com/devcontainers/base:ubuntu

RUN apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
        autoconf \
        build-essential \
        git-lfs \
        libncurses-dev \
        libssl-dev \
        m4 \
    && rm -rf /var/lib/apt/lists/*
