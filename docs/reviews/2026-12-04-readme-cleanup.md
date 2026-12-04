# README cleanup review

One Nit round reviewed `8b68cb4` against `0398605`. The code and comments aspects ran in parallel through the read-only Codex runner using the configured model and effort (`gpt-6.2-sol`, medium). Error handling, tests and type design were outside the README diff.

| Aspect   | Reviewer label | Severity  | Resolution                                                                                        |
| -------- | -------------- | --------- | ------------------------------------------------------------------------------------------------- |
| Code     | Important      | Important | Put bundle provenance before the visual check so the test cannot validate a stale installation.   |
| Comments | Important      | Important | State what each installer replaces so users can tell which installed formats will change.         |
| Comments | Important      | Important | Silence the source during playback so the check continues to deliver audio buffers to the plugin. |
| Comments | Suggestion     | Nit       | List first-build network access for the pinned dependency downloads.                              |

All four findings were taken. Outcome: ended: fixes changed no behavior. The changes are documentation only.

## Structural review

One Nit round reviewed `4a12d0f` against `0398605` with the anti-pattern and four cleanup reviewers running in parallel. The anti-pattern reviewer found an Important issue. Checking the installed bundle cannot identify an instance already running in the DAW. The README now tells readers to quit before installing, verify the installed bundle and launch the DAW with that copy.

The cleanup reviewers reported four suggestions. All were taken as Nits. The installation warning now names the commands it applies to, the Debug flag is next to the CLAP command, Usage has a separate CLAP diagnostics link, and the ledger describes the review outcome once. The reuse aspect found no issues. Outcome: ended: fixes changed no behavior.
