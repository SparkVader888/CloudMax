# CloudMax

CloudMax is an iOS cloud-gaming client project. This repository currently
contains a Better xCloud client for Xbox Cloud Gaming, built as a SwiftUI app
with a `WKWebView` and the official Better xCloud userscript.

The app is configured for modern iPhones, including iPhone 16 Plus. It supports
portrait and landscape layouts, detects controllers recognized by iOS, and
loads `https://www.xbox.com/play`. Connect a supported wired controller to the
iPhone USB-C port before or during play. iOS and WebKit determine whether a
specific controller is available to the game; CloudMax cannot guarantee
compatibility for every controller, adapter, cable, or OS version.

The controller monitor only observes GameController connect/disconnect
notifications for the status label. It does not poll or intercept controller
input; game input remains on the native iOS/WebKit and Better xCloud path.

CloudMax is independent and is not affiliated with or endorsed by Microsoft,
Xbox, or the Better xCloud project. Xbox and related marks belong to their
respective owners. Use at your own risk.

## Build and install

Building requires macOS and Xcode 16 or newer. First run
`./scripts/fetch-better-xcloud.sh` to download and verify the pinned official
userscript release. Then open `BetterXCloudiOS.xcodeproj`, select the
`BetterXCloudiOS` scheme and your iPhone, set your Apple Developer Team under
Signing & Capabilities, and replace the example bundle identifier with one
unique to your account. Then build and run. To install by IPA, archive and
export in Xcode using your own signing identity and provisioning profile. Do
not add signing certificates or Apple credentials to this repository.

The deployment target is iOS 16. The project has not been built or tested
against iOS 27 in this environment; validate it on the target iPhone using the
Xcode/iOS SDK you use to sign the app.

## CI

GitHub Actions builds the iOS Simulator target and, on pushes, produces
`CloudMax1-unsigned.ipa` as a downloadable workflow artifact. The unsigned IPA
must be signed with your own Apple account before installation. The current
pre-release is also available under GitHub Releases.

## Better xCloud userscript

The build downloads the unmodified official `better-xcloud.user.js` release
asset from `redphx/better-xcloud`, pinned to version `v6.7.13`, and verifies
its SHA-256 before packaging. The script is not checked into this repository.
The app bundle includes the relevant third-party license notice. See
[THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) for the source, license, and
checksum. Do not modify or redistribute the userscript as a standalone file;
obtain it from the official Better xCloud release.
