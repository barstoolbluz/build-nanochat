#!/bin/bash

cat << 'EOF'
╔══════════════════════════════════════════════════════════════════╗
║                    nanochat - Floxified                          ║
╚══════════════════════════════════════════════════════════════════╝

📍 Location: ~/dev/nanochat

🚀 QUICK START
──────────────────────────────────────────────────────────────────
1. Bootstrap (first time only):
   $ cd ~/dev/nanochat
   $ flox activate -- bash flox-bootstrap.sh

2. Activate environment:
   $ flox activate

3. Train a model:
   $ bash speedrun.sh        # ~4 hours on 8xH100, ~$100

4. Chat with model:
   $ python -m scripts.chat_cli -p "Hello!"
   $ python -m scripts.chat_web  # Web UI at http://localhost:8000

📦 BUILD & PUBLISH
──────────────────────────────────────────────────────────────────
Build tokenizer:     $ flox build rustbpe
Build full app:      $ flox build nanochat
Publish to catalog:  $ flox publish rustbpe
                     $ flox publish nanochat

🔧 ENVIRONMENT
──────────────────────────────────────────────────────────────────
Packages:  python3, uv, rustc, cargo, maturin, git, gcc, pkg-config
Data dir:  $HOME/.cache/nanochat
Python:    3.10 (in .venv)
PyTorch:   CPU (default), use 'uv sync --extra gpu' for GPU

📚 DOCUMENTATION
──────────────────────────────────────────────────────────────────
Flox setup:    FLOX_README.md
Summary:       FLOX_SUMMARY.md
Original docs: README.md
Manifest:      .flox/env/manifest.toml

💡 TIPS
──────────────────────────────────────────────────────────────────
- Bootstrap installs Rust via rustup (avoids Nix TLS issues)
- speedrun.sh automatically builds rustbpe tokenizer
- Models stored in ~/.cache/nanochat
- For GPU: uv sync --extra gpu (requires CUDA drivers)

EOF
