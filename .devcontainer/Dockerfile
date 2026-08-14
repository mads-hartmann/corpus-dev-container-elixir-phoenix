FROM mcr.microsoft.com/devcontainers/base:ubuntu

ARG ELIXIR_VERSION=1.15.8
ARG ELIXIR_SOURCE_SHA256=09e697ab13fc60f27adaba9b71f8793105acd4320a89b16be0ceb4a13426d779

USER root

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
      build-essential \
      ca-certificates \
      curl \
      erlang \
      erlang-dev \
      git \
      tar \
    && rm -rf /var/lib/apt/lists/*

RUN curl -fsSL "https://github.com/elixir-lang/elixir/archive/refs/tags/v${ELIXIR_VERSION}.tar.gz" -o /tmp/elixir.tar.gz \
    && echo "${ELIXIR_SOURCE_SHA256}  /tmp/elixir.tar.gz" | sha256sum -c - \
    && mkdir -p /tmp/elixir \
    && tar -xzf /tmp/elixir.tar.gz --strip-components=1 -C /tmp/elixir \
    && make -C /tmp/elixir install PREFIX=/usr/local \
    && rm -rf /tmp/elixir /tmp/elixir.tar.gz

USER vscode
