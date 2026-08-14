FROM mcr.microsoft.com/devcontainers/base:ubuntu

ARG ELIXIR_VERSION=1.15.8
ARG ELIXIR_SHA256=09e697ab13fc60f27adaba9b71f8793105acd4320a89b16be0ceb4a13426d779

RUN apt-get update \
    && export DEBIAN_FRONTEND=noninteractive \
    && apt-get install -y --no-install-recommends \
        build-essential \
        ca-certificates \
        curl \
        erlang-dev \
        erlang-nox \
    && curl -fsSL "https://github.com/elixir-lang/elixir/archive/refs/tags/v${ELIXIR_VERSION}.tar.gz" \
        -o /tmp/elixir.tar.gz \
    && echo "${ELIXIR_SHA256}  /tmp/elixir.tar.gz" | sha256sum --check --strict \
    && mkdir /tmp/elixir \
    && tar -xzf /tmp/elixir.tar.gz -C /tmp/elixir --strip-components=1 \
    && make -C /tmp/elixir -j"$(nproc)" \
    && make -C /tmp/elixir install \
    && rm -rf /tmp/elixir /tmp/elixir.tar.gz /var/lib/apt/lists/*
