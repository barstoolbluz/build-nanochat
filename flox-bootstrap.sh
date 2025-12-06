#!/bin/bash
set -e

echo "=== nanochat Flox Bootstrap ==="
echo ""

export NANOCHAT_BASE_DIR="$HOME/.cache/nanochat"
export OMP_NUM_THREADS=1

mkdir -p $NANOCHAT_BASE_DIR

if [ ! -d ".venv" ]; then
    echo "Creating Python virtual environment..."
    uv venv --python python3.10
fi

echo "Installing Python dependencies..."
uv sync --extra cpu

echo "Activating virtual environment..."
source .venv/bin/activate

echo ""
echo "Installing Rust toolchain via rustup (to avoid TLS issues)..."
if ! command -v rustup &> /dev/null; then
    curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y --default-toolchain stable
    source "$HOME/.cargo/env"
else
    echo "rustup already installed"
    source "$HOME/.cargo/env" 2>/dev/null || true
fi

echo ""
echo "Building rustbpe tokenizer..."
uv run maturin develop --release --manifest-path rustbpe/Cargo.toml

echo ""
echo "=== Bootstrap Complete ==="
echo ""
echo "nanochat is ready to use!"
echo ""
echo "Next steps:"
echo "  1. Activate the environment: flox activate"
echo "  2. Run speedrun: bash speedrun.sh"
echo "  3. Or chat with a model: python -m scripts.chat_cli"
echo "  4. Or serve web UI: python -m scripts.chat_web"
echo ""
