FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04

# Elixir is not available as a devcontainer base image or feature, and Ubuntu's
# apt ships Elixir 1.14 which does not satisfy this project's `~> 1.15` requirement.
# Install Erlang/OTP 25 from apt and a precompiled Elixir release matching that OTP.
ARG ELIXIR_VERSION=1.16.3
ARG ELIXIR_OTP=25

RUN apt-get update \
    && export DEBIAN_FRONTEND=noninteractive \
    && apt-get -y install --no-install-recommends erlang-nox erlang-dev unzip locales \
    && curl -fsSL -o /tmp/elixir.zip \
        "https://github.com/elixir-lang/elixir/releases/download/v${ELIXIR_VERSION}/elixir-otp-${ELIXIR_OTP}.zip" \
    && mkdir -p /usr/local/lib/elixir \
    && unzip -q -o /tmp/elixir.zip -d /usr/local/lib/elixir \
    && ln -sf /usr/local/lib/elixir/bin/elixir /usr/local/bin/elixir \
    && ln -sf /usr/local/lib/elixir/bin/elixirc /usr/local/bin/elixirc \
    && ln -sf /usr/local/lib/elixir/bin/iex /usr/local/bin/iex \
    && ln -sf /usr/local/lib/elixir/bin/mix /usr/local/bin/mix \
    && rm -f /tmp/elixir.zip \
    && locale-gen en_US.UTF-8 \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Elixir/Erlang expect a UTF-8 locale; without it the BEAM runs with latin1
# name encoding and warns that Elixir may malfunction.
ENV LANG=en_US.UTF-8 \
    LANGUAGE=en_US:en \
    LC_ALL=en_US.UTF-8
