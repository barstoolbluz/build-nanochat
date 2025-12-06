# nanochat - Floxified Setup

This repository has been floxified to provide a reproducible development and runtime environment using Flox.

## Quick Start

### 1. Bootstrap the Environment

First, run the bootstrap script to set up everything:

```bash
cd ~/dev/nanochat
flox activate -- bash flox-bootstrap.sh
```

This will:
- Create a Python virtual environment with `uv`
- Install all Python dependencies (CPU version by default)
- Install Rust toolchain via rustup (to avoid Nix TLS issues)
- Build the `rustbpe` tokenizer
- Set up necessary environment variables

### 2. Activate and Use

After bootstrapping, activate the environment:

```bash
flox activate
```

### 3. Run nanochat

Once activated, you can:

**Train a model (speedrun - ~4 hours on 8xH100):**
```bash
bash speedrun.sh
```

**Chat with a trained model (CLI):**
```bash
python -m scripts.chat_cli -p "Why is the sky blue?"
```

**Serve the web UI:**
```bash
python -m scripts.chat_web
```

## Building and Publishing Packages

### Build the rustbpe tokenizer

```bash
flox build rustbpe
```

This creates a standalone package with the compiled Rust tokenizer library.

### Build the complete nanochat package

```bash
flox build nanochat
```

This creates a complete package with:
- `nanochat-train` - Training script wrapper
- `nanochat-chat` - CLI chat interface
- `nanochat-web` - Web UI server
- All Python dependencies bundled

### Publish to a Flox catalog

```bash
flox publish rustbpe
flox publish nanochat
```

## Environment Variables

The following environment variables are automatically set:

- `NANOCHAT_BASE_DIR`: `$HOME/.cache/nanochat` - Where models and data are stored
- `OMP_NUM_THREADS`: `1` - OpenMP thread configuration

## GPU Support

By default, the environment installs CPU-only PyTorch. To use GPU:

1. Edit the bootstrap script or manually run:
   ```bash
   flox activate
   uv sync --extra gpu
   ```

2. Make sure you have CUDA drivers installed on your system

## Notes

- The bootstrap script installs Rust via rustup instead of using the Nix-provided rustc to avoid TLS allocation issues
- The Python virtual environment uses Python 3.10 as specified in pyproject.toml
- All data and models are stored in `$HOME/.cache/nanochat` by default

## Customization

Edit `.flox/env/manifest.toml` to:
- Add more packages to `[install]`
- Modify environment variables in `[vars]`
- Customize the activation hook in `[hook]`
- Adjust build scripts in `[build]`

## Original Documentation

See [README.md](README.md) for the original nanochat documentation.
