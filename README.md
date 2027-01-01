<div align="center">
  <a href="https://anatole.co/firefly.html"><img width="75" height="75" src="assets/icon.png" alt="Firefly Browser logo"></a>
  <h1>Firefly Browser</h1>
  <p>Fast, native WebKit browser for macOS.</p>
  <a href="#firefly-browser"><img src="assets/research-disclaimer-spaced.svg" width="100%" alt="THIS REPOSITORY IS A PERSONAL FORK MAINTAINED STRICTLY FOR RESEARCH, DEVELOPMENT, AND PERSONAL USE. WHILE THE SOURCE CODE REMAINS OPEN-SOURCE, THIS BUILD IS PROVIDED &quot;AS IS&quot;, WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED. USE AT YOUR OWN RISK. I ASSUME NO LIABILITY FOR ANY SECURITY VULNERABILITIES, STABILITY ISSUES, DATA LOSS, OR DAMAGES RESULTING FROM RUNNING, COMPILING, OR DISTRIBUTING THIS SOFTWARE. DO NOT USE THIS AS YOUR DAILY DRIVER OR IN ENVIRONMENTS REQUIRING STRICT SECURITY GUARANTEES."></a>
</div>
<br/>
<p align="center">
  <a href="https://www.apple.com/macos/"><img src="https://badgen.net/badge/macOS/15+/blue" alt="macOS 15+"></a>
  <a href="https://developer.apple.com/xcode/"><img src="https://badgen.net/badge/Xcode/15+/blue" alt="Xcode 15+"></a>
  <a href="https://swift.org"><img src="https://badgen.net/badge/Swift/5.9/orange" alt="Swift 5.9"></a>
  <a href="https://brew.sh"><img src="https://badgen.net/badge/Homebrew/used/yellow" alt="Homebrew"></a>
  <a href="LICENSE"><img src="https://badgen.net/badge/License/GPL-3.0/green" alt="GPL-3.0"></a>
</p>

## Overview

Firefly is an independent fork of [Ora Browser](https://github.com/the-ora/browser), originally developed by [yonaries](https://github.com/yonaries) and its contributors. Original authorship and GPL-3.0 licensing are preserved. Firefly is maintained independently.

Firefly is a macOS browser built with SwiftUI, AppKit, and WebKit. The project aims for a native, low-friction browsing experience without layering on unnecessary product surface area.

## Highlights

- Native macOS UI
- WebKit-based browsing
- Built-in content blocking and privacy protections
- Search engine customization
- URL suggestions and quick launcher
- Developer-focused features

## Quick Start

```bash
git clone https://github.com/hopeugetherpes/Firefly.git
cd Firefly
./scripts/setup.sh
open Firefly.xcodeproj
```

The setup script installs required tooling, installs git hooks, and regenerates the Xcode project.

## Development

- Main app target: `firefly`
- Project configuration is managed with `XcodeGen` in `project.yml`
- Regenerate the project after config changes with `xcodegen`
- Run tests in Xcode with `Product > Test` or via `xcodebuild test -scheme firefly -destination "platform=macOS"`

## Docs

- [Contributing](CONTRIBUTING.md)
- [Roadmap](ROADMAP.md)
- [Wiki](https://github.com/hopeugetherpes/Firefly/wiki)
- [Security](SECURITY.md)
- [Code of Conduct](CODE_OF_CONDUCT.md)

## Links

- [Releases](https://github.com/hopeugetherpes/Firefly/releases)
- [Issues](https://github.com/hopeugetherpes/Firefly/issues)

## License

Firefly Browser is licensed under [GPL-3.0](LICENSE). Third-party libraries used by this project are licensed under their own open-source licenses.

## macOS builds

Firefly targets Apple Silicon (ARM64) exclusively and requires macOS 15 or later. Intel Macs are not supported. The macOS workflow cross-compiles an ad-hoc-signed ARM64 preview DMG on an Intel runner and verifies the mounted package before uploading it. A separate automatic Apple Silicon validation workflow launches that exact packaged app and runs the native unit tests against the source build commit. If GitHub cannot allocate an ARM64 runner, retry the validation job or use its Run workflow button with the successful DMG build run ID and your preferred ARM runner image; this does not rebuild the DMG. An unavailable runner does not mean that native validation passed. For a Developer ID signed and notarized release, configure your own Apple credentials using .env.example and run scripts/build.sh on macOS. Preview builds do not have restricted Apple browser/passkey entitlements.

Firefly checks the public GitHub releases API on startup (can be disabled in Settings). It offers newer stable releases containing a Firefly DMG; it never installs updates automatically. GitHub receives ordinary connection metadata. Offline failures do not block browsing.
