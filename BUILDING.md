# Building VoiceInk

## Requirements

- macOS 15.0 or later
- Xcode with Swift 6.2 or later and Command Line Tools
- Git

## Build without whisper.cpp

The `VoiceInk-NoWhisper` scheme builds the app without cloning or compiling whisper.cpp. Clone and build:

```bash
git clone https://github.com/kun-g/VoiceInk.git
cd VoiceInk
xcodebuild -project VoiceInk.xcodeproj -scheme VoiceInk-NoWhisper \
  -derivedDataPath .nowhisper-build \
  -skipPackagePluginValidation -skipMacroValidation build
open .nowhisper-build/Build/Products/NoWhisper/VoiceInk.app
```

`make nowhisper` runs the same build and copies `VoiceInk.app` to `~/Downloads`. In Xcode, select the `VoiceInk-NoWhisper` scheme and press Run.

The scheme builds the `VoiceInk NoWhisper` app target, which compiles the same sources as `VoiceInk` but does not reference `whisper.xcframework`. It uses the `NoWhisper` build configuration: Release settings, ad-hoc signing for the app and its XPC service (no Apple Developer certificate), `VoiceInk.local.entitlements`, and the Swift flags `LOCAL_BUILD` and `NO_WHISPER`. The `VoiceInk` scheme and target are unchanged and still need `make whisper`.

When a new Swift package product is added to the `VoiceInk` target, add it to `VoiceInk NoWhisper` too.

What changes in this build:

- Local Whisper models (Tiny through Large v3 Turbo), the Import Whisper Model row, and the Whisper Prompt setting are hidden.
- Cloud transcription, custom OpenAI-compatible endpoints, Parakeet and the other FluidAudio models, transcribe.cpp models, and Apple Speech stay available.
- Like `make local`: no iCloud dictionary sync and no automatic updates, and macOS may ask for permissions again after each rebuild.

The first build resolves Swift packages from GitHub, so it needs network access.

## Local Build

```bash
git clone https://github.com/Beingpax/VoiceInk.git
cd VoiceInk
make local
open ~/Downloads/VoiceInk.app
```

`make local` prepares `whisper.xcframework` in `~/VoiceInk-Dependencies`, builds Release in `.local-build`, and copies `VoiceInk.app` to `~/Downloads`.

It uses `LocalBuild.xcconfig`, `VoiceInk.local.entitlements`, and the `LOCAL_BUILD` Swift flag. Without an override, it uses the only available Apple Development identity or falls back to ad-hoc signing when none or multiple are found.

Choose an identity explicitly:

```bash
make local LOCAL_CODESIGN_IDENTITY="<SHA or name>"
```

Force ad-hoc signing:

```bash
make local LOCAL_CODESIGN_IDENTITY=-
```

Local builds do not include iCloud dictionary sync or automatic updates. Ad-hoc builds may require macOS permissions again after rebuilding.

## Other Commands

- `make check` — verify required tools
- `make nowhisper` — build without whisper.cpp and copy `VoiceInk.app` to `~/Downloads`
- `make whisper` — prepare `whisper.xcframework`
- `make build` — build the standard Debug configuration
- `make dev` — build and launch `VoiceInk Dev.app`
- `make run` — launch `~/Downloads/VoiceInk.app`, or the first app found in DerivedData
- `make release` — create the signed release package
- `make release-setup` — configure release notarization credentials
- `make clean` — remove `~/VoiceInk-Dependencies`
- `make help` — list all commands

## Build with Xcode

```bash
make setup
open VoiceInk.xcodeproj
```

Select the `VoiceInk` scheme. Run builds `VoiceInk Dev.app`; Archive uses Release. `LOCAL_BUILD` applies only through `make local`.

## Troubleshooting

- Run `make check` to verify the required tools.
- Run `make whisper` if the framework is missing.
- If several Apple Development identities exist, set `LOCAL_CODESIGN_IDENTITY` explicitly.
- For additional help, open a [GitHub issue](https://github.com/Beingpax/VoiceInk/issues).
