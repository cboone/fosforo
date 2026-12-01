#!/usr/bin/env bash
# Exercise AppKit reload refusals in the rebuilt smoke executable.

set -euo pipefail

function main() {
  exec ./zig-out/bin/fosforo-smoke appkit
}

main "$@"
