#!/usr/bin/env bash
# Hold the watcher's baseline until smoke waits for it or edits the fixture.

set -euo pipefail

function main() {
  local delay_patch=docs/reviews/2026-12-02-appkit-watcher-delay.patch
  # The checked runner reuses the baseline checkout for the red setup.
  if ! git apply --reverse --check "${delay_patch}" 2> /dev/null; then
    git apply "${delay_patch}"
  fi
  bash docs/reviews/2026-12-01-appkit-reload-plants/setup.sh
}

main "$@"
