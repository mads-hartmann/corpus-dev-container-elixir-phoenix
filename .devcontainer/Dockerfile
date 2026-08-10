FROM mcr.microsoft.com/devcontainers/base:ubuntu-22.04

ARG ELIXIR_VERSION=1.15.8

RUN apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        erlang-base \
        erlang-crypto \
        erlang-dev \
        erlang-inets \
        erlang-parsetools \
        erlang-public-key \
        erlang-runtime-tools \
        erlang-ssl \
        erlang-tools \
        erlang-xmerl \
        make \
    && curl -fsSL "https://github.com/elixir-lang/elixir/archive/refs/tags/v${ELIXIR_VERSION}.tar.gz" \
        | tar -xz -C /tmp \
    && make -C "/tmp/elixir-${ELIXIR_VERSION}" compile \
    && make -C "/tmp/elixir-${ELIXIR_VERSION}" install PREFIX=/usr/local \
    && rm -rf "/tmp/elixir-${ELIXIR_VERSION}" \
    && rm -rf /var/lib/apt/lists/*
