# First AppKit shader reload review

`hotReloadPhase` samples `reloads` before writing the first live edit. `waitForReload` uses that baseline and keeps its six-second bound.

## Counter audit

The missed event requires a one-time publication between the trigger and the baseline read. AppKit frames continue to arrive while the display link runs, so its progress checks can request new frames from a baseline sampled after a transition.

| Site                                           | Ordering and purpose                                                                                                                                                                        |
| ---------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `hotReloadPhase`: first `waitForFrames`        | Absolute target of one on a new editor. A frame presented before the wait counts.                                                                                                           |
| `hotReloadPhase`: first edit                   | The watcher could publish the reload between the write and the baseline read. Moved the read before the write.                                                                              |
| `hotReloadPhase`: second edit                  | `before_second` precedes the write.                                                                                                                                                         |
| `hotReloadPhase`: malformed edit               | `before_broken` precedes the write. The post-refusal `reloads` read checks equality. The frame read requests a future frame after the refusal.                                              |
| `hotReloadPhase`: missing-function edit        | `before_renamed` precedes the write. The post-refusal `reloads` read checks equality. The frame read requests a future frame after the refusal.                                             |
| `hotReloadPhase`: oversized edit               | `before_oversized` precedes the write. `after_oversized` checks swap and fallback counts. The frame read requests a future frame after the refusal.                                         |
| `hotReloadPhase`: recovery                     | `before_recovery` precedes the write. The later frame read requests two frames after observing recovery. `windowsUploaded` checks the editor's cumulative count.                            |
| `waitForReload`                                | Polls the supplied absolute target and uses the final sample for diagnostics.                                                                                                               |
| `oneCycle`: show                               | Samples after `show` to require progress on the running display link. The upload check reads a cumulative count.                                                                            |
| `oneCycle`: resize to 1280 × 720               | Upload baseline precedes resize and audio processing. The wait requests two more frames after processing, then the upload count is compared to the earlier baseline.                        |
| `oneCycle`: resize to minimum                  | Requests two more frames after the resize.                                                                                                                                                  |
| `oneCycle`: clamp oversized height             | Requests two more frames after the resize.                                                                                                                                                  |
| `oneCycle`: restore default size               | Requests two more frames after the resize.                                                                                                                                                  |
| `oneCycle`: reopen                             | Absolute target of one on the reset frame counter. The upload check reads a cumulative count.                                                                                               |
| `oneCycle`: deactivate                         | Waits for a future frame to drain any in-flight read, takes the upload baseline, then waits for two more frames and compares upload counts. A second upload read reports the failure count. |
| `oneCycle`: torn windows                       | Checks the cumulative tear count and reads it again for failure output.                                                                                                                     |
| `oneCycle`: hide                               | Takes the frame baseline after `hide` returns and compares it after the observation interval.                                                                                               |
| `waitForFrames`                                | Polls the supplied target. A second read reports the count on timeout.                                                                                                                      |
| `appkitHalf`: live window buffers and textures | Checks both resource totals after the editors have been destroyed.                                                                                                                          |
| `reloadFallbackArms`: identical file           | `start` precedes synchronous `probe`. Later reads check its path, reloads, fallbacks, unreadable files and binding mismatches.                                                              |
| `reloadFallbackArms`: missing file             | `missing` precedes synchronous `probe`. Later reads check fallback and unreadable counts.                                                                                                   |
| `reloadFallbackArms`: malformed file           | `malformed` precedes synchronous `probe`. The later read checks rejection.                                                                                                                  |
| `reloadFallbackArms`: missing functions        | `renamed` precedes synchronous `probe`. The later read checks rejection.                                                                                                                    |
| `reloadFallbackArms`: moved binding            | `moved` precedes synchronous `probe`. `after_moved` checks binding, reload, rejection, fallback and unreadable counts.                                                                      |

## Plant

The variant waits for the first edit's reload, then samples a late baseline and runs the original wait. The plant requires the first-publication marker and that wait's timeout. The named smoke step rebuilds the harness in each private copy.

| Planted defect                                                      | Instrument                     | Result                         | Re-run                                       |
| ------------------------------------------------------------------- | ------------------------------ | ------------------------------ | -------------------------------------------- |
| Read the first reload baseline after the edit has already reloaded. | `smoke-appkit` first edit wait | See the verified record below. | `2026-12-02-appkit-first-reload-plants.json` |

## CI prose

The smoke header, `reloadFallbackArms` and `addSmokeSteps` describe the required AppKit step and the device-only startup fallback checks. The smoke job in `.github/workflows/ci.yml` runs those steps. The AppKit step has `timeout-minutes: 2`.

## Structural review

One Nit round covered the anti-pattern review and cleanup for reuse, simplification, efficiency and abstraction level. All four cleanup reviewers returned no findings.

| Reviewer label | Severity  | Decision                                                                                                                                                                                                                                                                                                                                           | Further review                            |
| -------------- | --------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------- |
| Important      | Important | Recorded for PROJECTS. `Watcher.start` spawns the thread, then `Watcher.run` takes the initial file stamp. If the first edit comes between the first frame and that stamp, the watcher can treat the edited file as its starting state and the harness can time out. This startup race predates the change and requires a separate scope decision. | No further round for the startup finding. |
| Nit            | Nit       | Corrected the stale AppKit advisory comment in `addSmokeSteps`.                                                                                                                                                                                                                                                                                    | Comment-only fix.                         |

The round ended with “ended: fixes changed no behavior.”

## Focused review

One Nit round covered code, errors, tests and comments. All four returned no findings. Clean at Nit. The change uses the existing counter type, so the type-design aspect was skipped.

Structural and focused reviews used GPT-6.1-Sol at high effort with an 872,000-token window.

## Trimming and local checks

One comment trim round shortened the build-step rationale. One prose trim round tightened the review ledger. Both used GPT-6.1-Sol at low effort with an 872,000-token window.

All four named smoke steps passed, including the 40-cycle leak check. Zig tests passed in Debug, ReleaseSafe and ReleaseFast. Local `zig build validate-shaders` stopped because Xcode reported a missing Metal Toolchain.

<!-- checked-plants:start -->

## Verified plants and controls

plant late-first-reload-baseline: named assertion reached; red exit 1; restored; green exit 0.

Evidence: `/Users/ctm/Development/projects/repos/fosforo/fosforo-164-reload-race/verification/first-reload-plant-reviewed/results.json`.

<!-- checked-plants:end -->
