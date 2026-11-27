FROM ubuntu

# Install dependencies
RUN apt-get update && apt-get install -y \
    curl \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Install mise
RUN curl https://mise.run | sh
ENV PATH="/root/.local/bin:${PATH}"

# Set up work directory
WORKDIR /build

# Copy mise configuration
COPY mise.toml .

# Install all tools
ENV MISE_DATA_DIR=/build/data
ENV MISE_TRUSTED_CONFIG_PATHS=/build
RUN mise install

# Copy binaries to the output directory at runtime (the host bind mount
# on /output hides anything written there during the build)
CMD ["sh", "-c", "mkdir -p /output/bin && find /build/data/installs -type f -executable -exec cp {} /output/bin/ \\; && cp -a /build/data /output/ && chown -R $(stat -c %u:%g /output) /output/bin /output/data"]
