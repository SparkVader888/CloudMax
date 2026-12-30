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

CloudMax is independent and is not affiliated with or endorsed by Microsoft,
Xbox, or the Better xCloud project. Xbox and related marks belong to their
respective owners. Use at your own risk.

## Build and install

Building requires macOS and Xcode 16 or newer. Open `BetterXCloudiOS.xcodeproj`,
select the `BetterXCloudiOS` scheme and your iPhone, set your Apple Developer
Team under Signing & Capabilities, and replace the example bundle identifier
with one unique to your account. Then build and run. To install by IPA, archive
and export in Xcode using your own signing identity and provisioning profile.
Do not add signing certificates or Apple credentials to this repository.

The deployment target is iOS 16. The project has not been built or tested
against iOS 27 in this environment; validate it on the target iPhone using the
Xcode/iOS SDK you use to sign the app.

## CI

GitHub Actions runs an unsigned iOS Simulator build on pushes and pull
requests. It checks compilation only; it does not produce a signed,
installable IPA.

## Better xCloud userscript

The bundled `BetterXCloudiOS/Resources/BetterXCloud.js` is the official
`better-xcloud.user.js` release asset from `redphx/better-xcloud`, pinned to
version `v6.7.13`. See [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) for
licensing and checksum details. Only update it from the official Better xCloud
repository and update the notice at the same time.
