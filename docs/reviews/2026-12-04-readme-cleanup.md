# README cleanup review

One Nit round reviewed `8b68cb4` against `0398605`. The read-only Codex runner reviewed code and comments in parallel at the configured settings (`gpt-6.2-sol`, medium). Error handling, tests and type design were outside the README diff.

| Aspect   | Reviewer label | Severity  | Resolution                                                                                        |
| -------- | -------------- | --------- | ------------------------------------------------------------------------------------------------- |
| Code     | Important      | Important | Put bundle provenance before the visual check so the test cannot validate a stale installation.   |
| Comments | Important      | Important | Name the installed formats each installer replaces.                                               |
| Comments | Important      | Important | Silence the source during playback so the check continues to deliver audio buffers to the plugin. |
| Comments | Suggestion     | Nit       | List first-build network access for the pinned dependency downloads.                              |

All four findings were taken. Outcome: ended: fixes changed no behavior. The changes are documentation only.

## Structural review

One Nit round reviewed `4a12d0f` against `0398605`. The anti-pattern reviewer and four cleanup reviewers ran in parallel. The anti-pattern reviewer found one Important issue. The installed bundle check cannot identify a plugin instance already running in the DAW. The README directs readers to quit the DAW before installing, verify the installed bundle, then launch the DAW with that copy.

All four cleanup suggestions were taken as Nits. The warning names the affected install commands. The Debug flag sits next to the CLAP command. Usage links separately to CLAP diagnostics. The ledger states the review outcome once. The reuse aspect found no issues. Outcome: ended: fixes changed no behavior.

## Trimming and validation

One read-only prose trim round reviewed `7f8e4b0`. The comment trim had no source comments in scope. One prose proposal was declined. “Test that copy” was less explicit than “Use the installed copy for the check.”
