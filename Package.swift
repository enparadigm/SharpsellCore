// swift-tools-version: 5.9
// Public iOS SDK: Sharpsell.services + Release xcframework binaryTargets.
// generate-sdk fills the SHARPSELL_SPM_* marker blocks from Frameworks/Release.

import PackageDescription

let package = Package(
    name: "SharpsellCore",
    platforms: [
        .iOS("15.0")
    ],
    products: [
        .library(
            name: "SharpsellCore",
            targets: [
                "SharpsellCore",
                // SHARPSELL_SPM_PRODUCT_TARGETS_BEGIN
                // SHARPSELL_SPM_PRODUCT_TARGETS_END
            ]
        )
    ],
    targets: [
        .target(
            name: "SharpsellCore",
            dependencies: [
                // SHARPSELL_SPM_BINARY_DEPS_BEGIN
                // SHARPSELL_SPM_BINARY_DEPS_END
            ],
            path: "Sources/SharpsellCore"
        ),
        // SHARPSELL_SPM_BINARY_TARGETS_BEGIN
        // SHARPSELL_SPM_BINARY_TARGETS_END
    ]
)
