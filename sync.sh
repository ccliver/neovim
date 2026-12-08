#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"
git pull --ff-only
nvim --headless "+Lazy! restore" +qa
