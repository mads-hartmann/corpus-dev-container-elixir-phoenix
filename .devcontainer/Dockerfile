FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04

ARG ELIXIR_VERSION=1.16.3
ARG OTP_VERSION=26.2.5.4
ARG ELIXIR_INSTALLER_COMMIT=2cff76555f3bff398193a3699bd9ec96bcce6766

RUN apt-get update \
    && apt-get install -y --no-install-recommends curl git-lfs unzip \
    && curl -fsSL "https://raw.githubusercontent.com/elixir-lang/elixir-lang.github.com/${ELIXIR_INSTALLER_COMMIT}/public/install.sh" -o /tmp/install-elixir.sh \
    && echo "18859f92620d3b9eaba009e248706c5ee2067d38ccebe482333233726a99e6f8  /tmp/install-elixir.sh" | sha256sum --check \
    && HOME=/opt/elixir sh /tmp/install-elixir.sh "elixir@${ELIXIR_VERSION}" "otp@${OTP_VERSION}" \
    && rm -f /tmp/install-elixir.sh \
    && rm -rf /var/lib/apt/lists/*

ENV LANG=C.UTF-8 \
    LC_ALL=C.UTF-8 \
    PATH="/opt/elixir/.elixir-install/installs/elixir/1.16.3-otp-26/bin:/opt/elixir/.elixir-install/installs/otp/26.2.5.4/bin:${PATH}"
