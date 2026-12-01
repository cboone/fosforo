# AppKit shader reload smoke review

`smoke-appkit` must fail if the display link stops presenting frames after a shader reload refusal. Each plant hides the test editor after the specified refusal counter advances, before the frame wait.

The manifest maps each variant to its refusal diagnostic and the `NoFramePresented` assertion. The setup rebuilds the smoke executable in each private checkout before its AppKit check.

## Structural review

One Nit round with the anti-pattern reviewer and four cleanup aspects. The cleanup reviewers raised no findings. The anti-pattern reviewer found two pre-existing issues:

- **Important, recorded, no further round.** The first successful reload captures its counter after writing the edit. A fast watcher can advance the counter before the read, causing `ShaderNeverReloaded`. The failed CI log shows both successful reloads completed and the failure occurred after the later malformed edit.
- **Nit, recorded, no further round.** The header and `reloadFallbackArms` still describe AppKit as advisory. CI already fails the job on an AppKit failure. This branch changes the refusal waits.

## Focused review and trimming

- One Nit round covered code, errors, tests and comments. The test reviewer labeled the shared timeout diagnostic a suggestion. Taken as a Nit because a later wait could satisfy the plant after the intended wait returned. Each plant now rejects a run that prints a marker after its targeted wait. Result for the smoke harness review was “ended: fixes changed no behavior.” The fix changed plant evidence only.
- One comment trim round proposed no edits. One prose trim round shortened the plant setup description.

Structural and focused reviewers used GPT-6.1-Sol at high effort. The trim reviewers used low effort.

<!-- checked-plants:start -->

## Verified plants and controls

plant malformed: named assertion reached; red exit 1; restored; green exit 0.

plant missing-function: named assertion reached; red exit 1; restored; green exit 0.

plant oversized: named assertion reached; red exit 1; restored; green exit 0.

Evidence: `/Users/ctm/Development/projects/repos/fosforo/fosforo-main-ci/verification/appkit-reload-plants-final/results.json`.

<!-- checked-plants:end -->
