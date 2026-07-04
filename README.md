# Gratuitous

A Rust terminal application project built with Ratatui.

## Prerequisites

Install the following before working on this project:

1. Rust toolchain (stable) via rustup
2. A terminal that supports modern TUI behavior (macOS Terminal, iTerm2, WezTerm, etc.)
3. Git

## Install From Release (One-Liners)

These commands install from GitHub Releases and are ready to paste directly into a terminal.

macOS:

```bash
curl -fsSL https://github.com/leenattress/gratuitous/releases/latest/download/install.sh | sh
```

Ubuntu/Debian:

```bash
curl -fsSL https://github.com/leenattress/gratuitous/releases/latest/download/install.sh | sh
```

Arch Linux:

```bash
curl -fsSL https://github.com/leenattress/gratuitous/releases/latest/download/install.sh | sh
```

Windows:

```powershell
powershell -c "irm https://github.com/leenattress/gratuitous/releases/latest/download/install.ps1 | iex"
```

Install a specific release version instead of latest:

```bash
curl -fsSL https://github.com/leenattress/gratuitous/releases/latest/download/install.sh | VERSION=v0.1.0 sh
```

```powershell
powershell -c "$env:VERSION='v0.1.0'; irm https://github.com/leenattress/gratuitous/releases/latest/download/install.ps1 | iex"
```

Notes:

- Linux installer auto-detects Arch/Manjaro and uses the Arch artifact; other Linux distros use the Ubuntu artifact.
- By default, macOS/Linux installs to `~/.local/bin` and Windows installs to `%LOCALAPPDATA%\\Programs\\gratuitous`.
- Release installers require a published tag release that includes `install.sh` and `install.ps1` assets.

## Updating

Yes, updating uses the exact same commands. Re-running the installer replaces the existing executable at the install path.

macOS / Ubuntu / Arch update:

```bash
curl -fsSL https://github.com/leenattress/gratuitous/releases/latest/download/install.sh | sh
```

Windows update:

```powershell
powershell -c "irm https://github.com/leenattress/gratuitous/releases/latest/download/install.ps1 | iex"
```

If the app is currently running, close it first before updating.

## Install Rust

On macOS/Linux:

```bash
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
```

Then reload your shell and verify:

```bash
rustc --version
cargo --version
```

## Clone And Enter The Project

```bash
git clone <your-repo-url>
cd gratuitous
```

## First-Time Setup

Fetch and lock dependencies:

```bash
cargo fetch
```

Optional but recommended tooling:

```bash
rustup component add rustfmt clippy
```

## Run The App

```bash
cargo run
```

## Common Development Commands

Build debug:

```bash
cargo build
```

Build release:

```bash
cargo build --release
```

Run tests:

```bash
cargo test
```

Lint:

```bash
cargo clippy --all-targets --all-features -- -D warnings
```

Format:

```bash
cargo fmt --all
```

Quick local verification before pushing:

```bash
cargo fmt --all --check
cargo clippy --all-targets --all-features -- -D warnings
cargo test
```

## Suggested Workflow

1. Create a feature branch.
2. Implement changes in small commits.
3. Run format, clippy, and tests locally.
4. Open a pull request.

## Recommended Project Layout As It Grows

As features expand, consider organizing code like this:

```text
src/
  app/        # application state and update logic
  ui/         # view rendering and layout
  input/      # keyboard/mouse event handling
  services/   # async tasks, external integrations
  main.rs     # startup, terminal lifecycle, app loop
```

## Dependency Management

Add crates:

```bash
cargo add <crate-name>
```

Update dependencies:

```bash
cargo update
```

## Troubleshooting

Terminal does not restore correctly after crash:

- Run `reset` in your shell.
- Re-run the app.

Build issues after Rust upgrade:

```bash
rustup update
cargo clean
cargo build
```

## Next Setup Steps For A Bigger Project

1. Add CI (format, clippy, test) for pull requests.
2. Add integration and snapshot tests for TUI behavior.
3. Introduce configuration handling (env/file-based).
4. Add logging and tracing for runtime diagnostics.
5. Document architecture decisions in a `docs/` folder.
