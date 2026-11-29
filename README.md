# AI.config

My AI-related configuration UwU :3

## Basic info
- [Pi](https://github.com/earendil-works/pi) as the primary coding agent.
- [Ponytail](https://github.com/DietrichGebert/ponytail) as the engineering workflow.
- [Playwright CLI](https://github.com/microsoft/playwright-cli) for browser automation and testing.
- Optional Claude Code and Codex integrations.
- Shared user instructions and custom skills.

## Installation

Supported platforms: macOS and Arch Linux.

Requires Homebrew on macOS or yay on Arch Linux.

```sh
./init.sh
```

The script installs required tools, creates configuration symlinks, and sets up agent integrations.

## Structure

```text
init.sh         # Setup entry point
skills/         # Custom agent skills
instructions/   # Shared user instructions
integrations/   # Agent-specific integrations
scripts/        # Installation and configuration scripts
```
