#!/usr/bin/env bash
# Verify SDK archive hashes in a fresh plant copy with no build directory.

set -euo pipefail

function main() {
  cmake -S cmake -B build
}

main "$@"
