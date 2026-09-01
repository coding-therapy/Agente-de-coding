#!/usr/bin/env bash
set -euo pipefail

# Idempotent repository bootstrap for the opencode Bun monorepo.
# Installs the pinned Bun toolchain if it is missing, then installs workspace deps.

BUN_VERSION="1.3.14"
export BUN_INSTALL="${BUN_INSTALL:-$HOME/.bun}"
export PATH="$BUN_INSTALL/bin:$PATH"

if ! command -v bun >/dev/null 2>&1; then
  curl -fsSL https://bun.sh/install | bash -s "bun-v${BUN_VERSION}"
fi

bun --version
bun install
