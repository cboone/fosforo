# AppKit watcher startup review

The first reload phase waits for the first frame and the same editor's watcher to record its baseline. Both conditions share the existing frame timeout. The source canary checks the initial value, the release store and acquire load, and publication after the baseline.

| Planted defect                                                           | Instrument                        | Result                         | Re-run                                        |
| ------------------------------------------------------------------------ | --------------------------------- | ------------------------------ | --------------------------------------------- |
| Skip the readiness wait while the watcher holds off taking its baseline. | First edit wait in `smoke-appkit` | See the verified record below. | `2026-12-02-appkit-watcher-stamp-plants.json` |

## Structural review

One Nit round covered anti-patterns and cleanup for reuse, simplification, efficiency and abstraction level. The anti-pattern reviewer found a Nit in the renderer seam documentation. The fix updated the operation count and documented the getter. All four cleanup reviewers returned no findings. The round ended with “ended: fixes changed no behavior”.

## Focused review

One Nit round covered code, errors, tests, comments and type design. The test reviewer suggested deterministic coverage of the readiness wait. Taken as a Nit because the first plant could fail with the readiness wait removed. The setup now holds the baseline until the harness observes a frame with readiness pending or writes the first edit. The green checks require the former and the plant bypasses the wait to prove the latter fails. The other four reviewers returned no findings. The round ended with “ended: fixes changed no behavior”.

Structural and focused reviews used GPT-6.1-Sol at high effort with an 872,000-token window.

## Trimming and validation

One comment trim round shortened the polling rationale. One prose trim round tightened the smoke note and ledger. Both used GPT-6.1-Sol at low effort with an 872,000-token window.

The implementation build and Zig tests in Debug, ReleaseSafe and ReleaseFast passed. GPU, trace and AppKit smoke passed, as did the leak check at 40 and 400 cycles. Local `zig build validate-shaders` exited 1 because Xcode could not find the Metal Toolchain. CI runs shader validation.

<!-- checked-plants:start -->

## Verified plants and controls

plant edit-before-initial-stamp: named assertion reached; red exit 1; restored; green exit 0.

Evidence: `/Users/ctm/Development/projects/repos/fosforo/fosforo-167-watcher-stamp/verification/appkit-watcher-delayed-verified/results.json`.

<!-- checked-plants:end -->
