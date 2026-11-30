// swift-tools-version:5.9
// Thin public iOS SDK API (`Sharpsell.services`).
// Do not depend on FlutterNativeIntegration here — Xcode errors with a duplicate
// FlutterFramework identity if FNI is nested under this package and also added
// to the host. Host apps add FlutterNativeIntegration themselves and compile
// Sources/SharpsellCore into the app target.

import PackageDescription

let package = Package(
    name: "SharpsellCore",
    platforms: [.iOS("15.0")],
    products: [
        .library(
            name: "SharpsellCore",
            targets: ["SharpsellCore"]
        ),
    ],
    targets: [
        .target(
            name: "SharpsellCore"
        ),
    ]
)
