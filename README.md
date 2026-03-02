# bionic-arm

A folder-based monorepo for a robotics stack that combines:
- `hardware/` (electronics, CAD, manufacturing outputs),
- `firmware/` (embedded software, Zephyr-oriented),
- `tools/` (desktop tooling, CMake/Qt),
- `ai/` (Python AI/ML components),
- `docs/` (architecture and technical decisions).

This repository intentionally does not use Nx/Bazel. Commands are orchestrated with `just`.

## Repository Layout

- [`docs/`](docs/) - architecture and documentation templates
- [`hardware/`](hardware/) - hardware module and project folders
- [`firmware/`](firmware/) - embedded module placeholders
- [`tools/`](tools/) - desktop tooling module and projects
- [`ai/`](ai/) - AI module and project folders
- [`scripts/`](scripts/) - helper scripts
- [`.github/workflows/`](.github/workflows/) - module-scoped CI pipelines

Project folders are stored directly inside modules with short names, for example:
- `hardware/example/`
- `tools/example/`
- `ai/example/`

## Quick Start

1. Install `just` and `python3.11+`.
2. Run bootstrap:

```bash
./scripts/bootstrap.sh
```

3. List available commands:

```bash
just --list
```

4. Example commands:

```bash
just ai-lint
just ai-test
just tools-config
just tools-build
just fw-build board=native_sim
```

## Module Guides

- [`hardware/README.md`](hardware/README.md)
- [`firmware/README.md`](firmware/README.md)
- [`tools/README.md`](tools/README.md)
- [`ai/README.md`](ai/README.md)
- [`docs/architecture.md`](docs/architecture.md)
