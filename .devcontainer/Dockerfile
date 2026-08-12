FROM mcr.microsoft.com/devcontainers/base:ubuntu

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        autoconf \
        build-essential \
        libncurses-dev \
        libssl-dev \
        libssh-dev \
        m4 \
        unixodbc-dev \
        xsltproc \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*
