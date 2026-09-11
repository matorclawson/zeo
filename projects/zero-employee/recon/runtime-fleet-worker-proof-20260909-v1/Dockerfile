FROM zeo-fleet-governance-base:0d18ca32e590
RUN apt-get update && apt-get install -y --no-install-recommends ffmpeg xz-utils && rm -rf /var/lib/apt/lists/*
COPY node-v22.23.2-linux-arm64.tar.xz /tmp/node22.tar.xz
COPY node-v24.21.0-linux-arm64.tar.xz /tmp/node24.tar.xz
RUN mkdir -p /opt/node22 /opt/node24 && tar -xJf /tmp/node22.tar.xz -C /opt/node22 --strip-components=1 && tar -xJf /tmp/node24.tar.xz -C /opt/node24 --strip-components=1 && rm /tmp/node22.tar.xz /tmp/node24.tar.xz
ENV PATH="/opt/node24/bin:${PATH}"
RUN uv python install 3.12 3.13 3.14
ENV UV_PYTHON=3.14
RUN /opt/node22/bin/node --version && /opt/node24/bin/node --version && uv python list --only-installed && ffmpeg -version && go version && zeo --version
