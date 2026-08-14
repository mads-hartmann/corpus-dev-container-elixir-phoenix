FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04

ARG ELIXIR_VERSION=1.16.3

RUN apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
        build-essential \
        ca-certificates \
        curl \
        erlang-dev \
        erlang-nox \
        unzip \
    && curl -fsSL "https://github.com/elixir-lang/elixir/releases/download/v${ELIXIR_VERSION}/elixir-otp-25.zip" -o /tmp/elixir.zip \
    && unzip /tmp/elixir.zip -d /usr/local/lib/elixir \
    && ln -s /usr/local/lib/elixir/bin/elixir /usr/local/bin/elixir \
    && ln -s /usr/local/lib/elixir/bin/elixirc /usr/local/bin/elixirc \
    && ln -s /usr/local/lib/elixir/bin/iex /usr/local/bin/iex \
    && ln -s /usr/local/lib/elixir/bin/mix /usr/local/bin/mix \
    && rm -f /tmp/elixir.zip \
    && rm -rf /var/lib/apt/lists/*
