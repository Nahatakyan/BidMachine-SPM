// swift-tools-version:5.9
import PackageDescription

// Local SPM vendor of BidMachine's CocoaPods-only `BidMachineAdMobAdapter`
// (upstream pod `BidMachineAdMobAdapter ~> 3.5.0`, vendored from repo HEAD 3.5.0.1).
//
// Rationale: the upstream pod pulls its OWN copy of `Google-Mobile-Ads-SDK` and
// `BidMachine`. The app already links both via SPM. Vendoring the adapter's pure-Swift
// sources as a local package lets it compile against the app's existing SPM products,
// avoiding a duplicate GoogleMobileAds.
//
// The adapter sources are pure Swift. The only non-SPM dependency in the upstream
// sources was `import StackModules` (a transitive pod of the BidMachine pod, used only
// for `UIViewController.stk_topPresented`); that single helper is reimplemented in
// `StackModulesShim.swift`. No ObjC interop / module map is required by the sources
// themselves — the umbrella header in the pod existed only because the pod shipped a
// compiled framework.
let package = Package(
    name: "BidMachineGoogleAdapter",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "BidMachineAdMobAdapter",
            targets: ["BidMachineAdMobAdapter"]
        )
    ],
    dependencies: [
        // Match the app's resolved SPM packages. These are declared in the app's root
        // Dependencies/Package.swift; the version ranges below are intentionally permissive
        // so this local package never drives resolution — the root manifest pins versions.
        .package(
            url: "https://github.com/googleads/swift-package-manager-google-mobile-ads.git",
            "13.0.0"..<"14.0.0"
        ),
        .package(
            url: "https://github.com/bidmachine/BidMachine-SPM",
            // Capped at 3.6 (upToNextMinor 3.5): the adapter uses `BidMachine.BidMachineSynchronized`,
            // which was removed in BidMachine 3.7. Do NOT widen without updating the adapter sources.
            "3.5.0"..<"3.6.0"
        )
    ],
    targets: [
        .target(
            name: "BidMachineAdMobAdapter",
            dependencies: [
                .product(
                    name: "GoogleMobileAds",
                    package: "swift-package-manager-google-mobile-ads"
                ),
                .product(
                    name: "BidMachine",
                    package: "BidMachine-SPM"
                )
            ],
            path: "Sources/BidMachineAdMobAdapter",
            // Ship the upstream privacy manifest so the adapter's data declarations
            // survive App Store privacy-report aggregation.
            resources: [
                .copy("PrivacyInfo.xcprivacy")
            ]
        )
    ]
)
