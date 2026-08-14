FROM hexpm/elixir:1.15.7-erlang-26.1.2-ubuntu-jammy-20230126 AS elixir

FROM mcr.microsoft.com/devcontainers/base:ubuntu-22.04

COPY --from=elixir /usr/local /usr/local

RUN apt-get update \
    && apt-get install -y --no-install-recommends git-lfs \
    && rm -rf /var/lib/apt/lists/* \
    && mix local.hex --force \
    && mix local.rebar --force
