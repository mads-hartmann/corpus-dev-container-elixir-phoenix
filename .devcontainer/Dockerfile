FROM hexpm/elixir:1.18.4-erlang-25.0.4-debian-bookworm-20260803-slim

RUN apt-get update \
  && apt-get install -y --no-install-recommends ca-certificates curl git \
  && rm -rf /var/lib/apt/lists/*
