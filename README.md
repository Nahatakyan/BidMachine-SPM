# BidMachineGoogleAdapter

A standalone Swift Package Manager (SPM) vendoring of BidMachine's CocoaPods-only
`BidMachineAdMobAdapter` pod (upstream `BidMachineAdMobAdapter ~> 3.5.0`).

The package exposes a single library product, **`BidMachineAdMobAdapter`**, containing
the adapter's pure-Swift sources so they compile against SPM-distributed
`Google-Mobile-Ads-SDK` and `BidMachine` instead of pulling their own CocoaPods copies.

## Why this exists

The upstream pod ships a compiled framework and drags in its **own** copies of
`Google-Mobile-Ads-SDK` and `BidMachine`. If your app already links both via SPM, that
produces duplicate `GoogleMobileAds`. Vendoring the adapter's (pure-Swift) sources as a
package lets the adapter compile against your app's existing SPM products, avoiding the
duplicate.

## `StackModulesShim` note

The upstream sources had a single non-SPM dependency: `import StackModules` (a transitive
pod of the `BidMachine` pod), used only for the `UIViewController.stk_topPresented`
helper that locates the controller to present full-screen ads from. The SPM `BidMachine`
product ships one monolithic `BidMachine.xcframework` and does **not** expose a separate
`StackModules` module, so `import StackModules` cannot resolve under SPM. That one symbol
is reimplemented in `Sources/BidMachineAdMobAdapter/StackModulesShim.swift` — minimal and
behaviorally equivalent to "top-most presented VC from the key window's root". No ObjC
interop / module map is required.

## Dependencies

Declared in `Package.swift` (intentionally permissive ranges so this package never drives
resolution — the consuming app's manifest pins the exact versions):

- [Google Mobile Ads SDK (SPM)](https://github.com/googleads/swift-package-manager-google-mobile-ads) — `13.0.0 ..< 14.0.0`
- [BidMachine (SPM)](https://github.com/bidmachine/BidMachine-SPM) — `3.5.0 ..< 4.0.0`

## Supported versions

- BidMachine **3.5.x**
- Google Mobile Ads (GMA) **13.x**
- iOS 13+

## Privacy manifest

`Sources/BidMachineAdMobAdapter/PrivacyInfo.xcprivacy` is shipped as a `.copy` resource so
the adapter's data-collection declarations survive App Store privacy-report aggregation.

## Usage

```swift
// Package.swift
dependencies: [
    .package(url: "<REPO_URL>", from: "1.0.0")
]
// target:
.product(name: "BidMachineAdMobAdapter", package: "BidMachineGoogleAdapter")
```
