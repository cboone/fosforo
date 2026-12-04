# Fósforo

Fósforo is a GPU-rendered phosphor oscilloscope and signal-analysis plugin for Apple Silicon Macs. This repository is for developers and early testers who want to build the plugin from source and try it in a DAW. It is in early development, with no release yet.

## Installation

### Requirements

- macOS on Apple Silicon
- [Zig](https://ziglang.org/) 0.17.1 (pinned in `build.zig.zon`)
- Xcode, for the Apple frameworks and SDK
- CMake 3.21 or newer, only if building the Audio Unit for Logic
- Network access to GitHub for the first build, when Zig and CMake fetch their pinned dependencies

### Build from source

Clone the repository and go to its root.

```bash
git clone https://github.com/cboone/fosforo.git
cd fosforo
```

Quit the DAW before installing. The install commands below replace any existing Fósforo bundles of the formats they install under `~/Library/Audio/Plug-Ins/` and report the installed bundle hashes and provenance.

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

Launch the DAW, add Fósforo to a track that plays audio, and open the plugin editor. The plugin passes stereo audio through unchanged. Its resizable editor displays a trailing window of one channel.

Play a steady tone and silence the source upstream of Fósforo while playback continues. Confirm that the trace follows the tone and settles to a flat line.

For CLAP render-rate logging, follow the [diagnostics notes](./docs/notes/reading-diagnostics.md).

## Current capabilities

Fósforo has been verified in REAPER as a CLAP and in Logic Pro as an AUv2 built with [clap-wrapper](https://github.com/free-audio/clap-wrapper). It saves and restores its state. The Metal renderer accumulates and fades the trace over time, with slower sweeps appearing brighter. The trace follows the samples, so intersample peaks are not yet visible. The [trace and phosphor notes](./docs/notes/trace-and-phosphor-physics.md) describe the display in detail.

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
