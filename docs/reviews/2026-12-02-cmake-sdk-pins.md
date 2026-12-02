# CMake wrapper SDK pinning review

CMake fetches the same SDK versions the wrapper used before, CLAP 1.2.6 and AudioUnitSDK 1.1.0. It verifies each commit-addressed archive with SHA-256 and supplies the extracted source through the wrapper's existing SDK overrides.

## Structural review

One Nit round covered the CMake change with the anti-pattern reviewer and the reuse, simplification, efficiency and abstraction cleanup reviewers. All five returned no findings. Clean at Nit.

## Focused review

One Nit round covered code, errors, tests and comments for the CMake change and plant inputs. The comments reviewer labeled the missing fresh-build precondition a suggestion. It counted as a Nit because direct reruns could reuse an existing CMake cache. The plant runner uses a fresh copy. The comment now states the precondition. No other findings. The result was “ended: fixes changed no behavior.”

Structural and focused reviews used GPT-6.1-Sol at high effort.

## Trimming

GPT-6.1-Sol ran one round each at low effort. The comment pass proposed no changes. The prose pass shortened the review entries.

## Local checks

A cold CMake 4.4.5 configure reported CLAP 1.2.6 and used the extracted AudioUnitSDK path even with the old download flag set in the cache. The AudioUnitSDK static library, wrapper shared library and both plugin entry objects compiled. Zig tests passed in Debug, ReleaseSafe and ReleaseFast.

<!-- checked-plants:start -->

## Verified plants and controls

plant wrong-clap-hash: named assertion reached; red exit 1; restored; green exit 0.

plant wrong-audiounit-hash: named assertion reached; red exit 1; restored; green exit 0.

Evidence: `/Users/ctm/Development/projects/repos/fosforo/fosforo-sdk-pinning/verification/cmake-sdk-pins-plants-final/results.json`.

<!-- checked-plants:end -->
