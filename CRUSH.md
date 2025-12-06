# CRUSH.md - nanochat Development Guide

## Build & Test Commands
- **Run all tests**: `pytest tests/ -v`
- **Run single test**: `pytest tests/test_engine.py::test_kv_cache_resize -v`
- **Run tests (skip slow)**: `pytest tests/ -v -m "not slow"`
- **Build Rust extension**: `maturin develop --release` (in rustbpe/)
- **Install dependencies**: `uv sync` or `uv sync --extra gpu` for CUDA

## Code Style & Conventions

### Python
- **Imports**: Standard library first, then third-party (torch, etc.), then local (nanochat.*)
- **Formatting**: No strict formatter enforced; follow existing style in files
- **Types**: Use type hints sparingly; dataclasses for configs (see `GPTConfig`)
- **Docstrings**: Module-level docstrings at top; function docstrings for complex logic only
- **Naming**: snake_case for functions/variables, PascalCase for classes
- **No comments**: Avoid inline comments unless absolutely necessary for clarity

### Architecture Patterns
- **Functional style**: Prefer pure functions (e.g., `norm()`, `apply_rotary_emb()`)
- **No bias in linear layers**: All `nn.Linear` use `bias=False`
- **Minimal dependencies**: Avoid adding new libraries; use torch, datasets, fastapi, tiktoken
- **Device handling**: Use `autodetect_device_type()` from `nanochat.common`
- **Distributed training**: Use `get_dist_info()` for DDP rank/world_size

### Error Handling
- Use assertions for invariants and shape checks
- Minimal try/except; let errors propagate unless specific handling needed
- Use `print0()` for distributed-safe logging (only rank 0 prints)

### File Organization
- Scripts in `scripts/` (base_train.py, chat_sft.py, etc.)
- Core modules in `nanochat/` (engine.py, gpt.py, dataloader.py, etc.)
- Tests in `tests/` with `test_*.py` naming
- Tasks/evals in `tasks/` (arc.py, gsm8k.py, etc.)
