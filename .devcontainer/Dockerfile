FROM mcr.microsoft.com/devcontainers/base:2.0.4-noble

# Erlang/OTP from Ubuntu (OTP 25) plus inotify-tools for Phoenix live reload.
RUN apt-get update && export DEBIAN_FRONTEND=noninteractive \
    && apt-get -y install --no-install-recommends \
        erlang-nox \
        erlang-dev \
        inotify-tools \
        unzip \
    && rm -rf /var/lib/apt/lists/*

# Elixir from the official precompiled release matching OTP 25.
# Ubuntu apt only ships Elixir 1.14, but the project requires ~> 1.15.
ENV ELIXIR_VERSION=1.16.3
RUN curl -fsSL -o /tmp/elixir.zip \
        "https://github.com/elixir-lang/elixir/releases/download/v${ELIXIR_VERSION}/elixir-otp-25.zip" \
    && unzip -q /tmp/elixir.zip -d /usr/local/elixir \
    && rm /tmp/elixir.zip
ENV PATH="/usr/local/elixir/bin:${PATH}"
