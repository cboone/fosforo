#!/usr/bin/env bash
# Build the smoke executable in the private plant checkout.

set -euo pipefail

function main() {
  zig build smoke-gpu
}

main "$@"
