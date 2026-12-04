# Fósforo

Fósforo is a GPU-rendered phosphor oscilloscope and signal-analysis plugin for Apple Silicon Macs. This repository helps developers and early testers build it from source and try it in a DAW. Fósforo is in early development and has no release yet.

## Installation

### Requirements

- macOS on Apple Silicon
- [Zig](https://ziglang.org/) 0.17.1 (pinned in `build.zig.zon`)
- Xcode, for the Apple frameworks and SDK
- CMake 3.21 or newer, only if building the Audio Unit for Logic
- GitHub access on the first build so Zig and CMake can fetch their pinned dependencies

### Build from source

```bash
git clone https://github.com/cboone/fosforo.git
cd fosforo
```

Quit the DAW before installing. The commands below replace existing Fósforo bundles under `~/Library/Audio/Plug-Ins/` for the formats they install. They report the installed bundles’ hashes and provenance.

For a CLAP host such as REAPER, build and install the CLAP bundle. Omit `--release=fast` for a Debug build with render-rate logging.

```bash
zig build --release=fast install-clap
```

For Logic Pro, build and install both the CLAP and AUv2 bundles.

```bash
zig build --release=fast install-plugins
```

## Usage

Verify the installed bundle hash and provenance before opening the DAW. Use the installed copy for the check. [Host verification notes](./docs/notes/host-verification.md)

Launch the DAW, add Fósforo to a track playing audio, and open its editor. Fósforo passes stereo audio through unchanged. Its resizable editor shows a trailing window of one channel.

Play a steady tone. Silence its source upstream of Fósforo while playback continues. Confirm the trace follows the tone, then settles to a flat line.

For CLAP render-rate logging, follow the [diagnostics notes](./docs/notes/reading-diagnostics.md).

## Current capabilities

Fósforo has been verified in REAPER as a CLAP and in Logic Pro as an AUv2 built with [clap-wrapper](https://github.com/free-audio/clap-wrapper). It saves and restores state. The Metal renderer accumulates and fades the trace. Slower sweeps appear brighter. The trace follows the samples, so intersample peaks remain invisible. See the [trace and phosphor notes](./docs/notes/trace-and-phosphor-physics.md) for display details.

## Roadmap

[The build plan](./docs/plans/todo/2026-07-25-repo-foundation-and-phased-build-plan.md) describes the sequencing and exit criteria for each phase. [The design brainstorm](./docs/design/scope-plugin-handoff.md) records the original scope.

| Phase | Scope                                                                       | Status      |
| ----- | --------------------------------------------------------------------------- | ----------- |
| 0     | Repository foundation, build skeleton, ADRs                                 | Complete    |
| 1     | Walking skeleton: loads in a host and renders a cleared drawable            | Complete    |
| 2     | Signal path: history buffer, audio tap, trailing-window read, a crude trace | Complete    |
| 3     | The phosphor renderer: accumulation, tonemap, decay, beam geometry          | In progress |
| 4     | Triggering, including host-transport-locked and pitch-locked sweeps         | Planned     |
| 5     | Measurement and interaction: cursors, musically literate readouts           | Planned     |
| 6     | Ship v0.1.0                                                                 | Planned     |

Deferred past v0.1.0 by [ADR 0012](./docs/adr/0012-phosphor-oscilloscope-first.md): multi-instance kick and bass alignment, the stereo lenses, and the rest of the analyzer family. [ADR 0011](./docs/adr/0011-auv2-first.md) defers AUv3, VST3, AAX and a standalone build; [ADR 0001](./docs/adr/0001-mac-first-apple-silicon.md) rules out Windows, Linux and Intel Macs.

## License

[MIT License](./LICENSE).
