// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "sharpsell",
    platforms: [
        .iOS("15.0"),
    ],
    products: [
        .library(name: "sharpsell", targets: ["sharpsell"]),
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework"),
    ],
    targets: [
        .target(
            name: "sharpsell",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            // SPM cannot compile Swift and Objective-C in one target. The .m
            // only forwarded registerWithRegistrar to the Swift class, which is
            // now exposed as SharpsellPlugin.
            exclude: ["SharpsellPlugin.m"],
            linkerSettings: [
                .linkedFramework("CoreTelephony"),
                .linkedFramework("MessageUI"),
            ]
        ),
    ]
)
