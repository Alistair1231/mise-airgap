# Mise Airgap Bundle

Airgap prep using mise. Easily collect up-to-date binaries of programs.

## Setup (Internet-connected machine)

```bash
# Build container and extract binaries
docker compose up --build

# Create bundle
tar acvf mise-airgap-bundle.tzst bin/ data/
```

## Deploy (Airgap machine)

```bash
# Extract bundle
tar xvf mise-airgap-bundle.tzst

# Copy binaries to /usr/local/bin
sudo cp bin/* /usr/local/bin/
```
