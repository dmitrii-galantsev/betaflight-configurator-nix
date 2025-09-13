# Betaflight Configurator Nix Flake

Simple flake to build and run Betaflight Configurator from source.

## Usage

1. First build (will fail with hash mismatch):
```bash
nix build github:dmitrii-galantsev/betaflight-configurator-nix
```

2. Copy the correct hash from the error message and update it in `flake.nix`

3. Build again:
```bash
nix build
```

4. Run:
```bash
nix run
# or
./result/bin/betaflight-configurator
```

## Install to profile

```bash
nix profile install github:dmitrii-galantsev/betaflight-configurator-nix
```

## Serial Port Access

Add your user to the dialout group:
```bash
sudo usermod -aG dialout $USER
```
Then log out and back in.

## Notes

- Builds from the master branch (latest upstream)
- Uses Chromium to run the PWA with Web Serial API support
- Requires updating the source hash when upstream changes
