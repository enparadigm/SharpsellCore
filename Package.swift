// swift-tools-version:5.9
// Public iOS SDK API (`Sharpsell.services`).
// Hosts add this repo from git (File → Add Package Dependencies). Path-depends
// on FlutterNativeIntegration — do not also add FNI (duplicate FlutterFramework).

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
    dependencies: [
        .package(
            name: "FlutterNativeIntegration",
            path: "SwiftPackages/FlutterNativeIntegration"
        ),
    ],
    targets: [
        .target(
            name: "SharpsellCore",
            dependencies: [
                .product(
                    name: "FlutterNativeIntegration",
                    package: "FlutterNativeIntegration"
                ),
            ]
        ),
    ]
)
