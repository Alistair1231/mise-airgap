# Mise Airgap Bundle

Airgap prep using mise. Easily collect up-to-date binaries of programs.

## Setup (Internet-connected machine)

```bash
# Create your tool list from the example
cp mise.toml.example mise.toml
# Edit mise.toml to add/remove tools

# Build container and extract binaries
docker compose up --build

# Create bundle
tar acvf mise-airgap-bundle.tzst bin/ data/
```

The builder runs as `linux/amd64` (set in `compose.yml`), so binaries target
x86_64 even when building on an ARM host (e.g. Apple Silicon). Change
`platform` there if your airgap machine uses a different architecture.

## Deploy (Airgap machine)

```bash
# Extract bundle
tar xvf mise-airgap-bundle.tzst

# Copy binaries to /usr/local/bin
sudo cp bin/* /usr/local/bin/
```
