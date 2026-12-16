// swift-tools-version: 5.9

import Foundation
import PackageDescription

// The plugin as a Swift package, for apps that have enabled Flutter's Swift Package Manager
// support; other apps get the podspec. Flutter warns that a plugin without a Package.swift will
// become an error in a future version.
//
// It builds the plugin's Swift sources against daily-ios, from the daily-client-ios package.

// The daily-ios release this plugin binds to: "daily-ios" in
// daily-flutter/native-sdk-versions.json, which the podspec reads too, so the two cannot drift
// apart. The file ships with the plugin, so failing to read it is a packaging error, reported as
// one rather than covered by a fallback version that would go stale with the next bump.
//
// Resolved through symlinks first: Flutter does not build this package where it is, but through
// a link to it in ios/Flutter/ephemeral/Packages/.packages, and #filePath is the path through
// that link. Three levels up from there is the app's Packages directory, not the plugin.
let nativeSdkVersionsPath = URL(fileURLWithPath: #filePath)
    .resolvingSymlinksInPath()
    .deletingLastPathComponent()
    .deletingLastPathComponent()
    .deletingLastPathComponent()
    .appendingPathComponent("native-sdk-versions.json")

guard
    let nativeSdkVersionsData = try? Data(contentsOf: nativeSdkVersionsPath),
    let nativeSdkVersions = try? JSONSerialization.jsonObject(
        with: nativeSdkVersionsData
    ) as? [String: Any],
    let dailyVersionText = nativeSdkVersions["daily-ios"] as? String,
    let dailyVersion = Version(dailyVersionText)
else {
    fatalError("daily_flutter: no \"daily-ios\" version in \(nativeSdkVersionsPath.path)")
}

// Flutter generates its own FlutterFramework package beside this one, and warns on every build
// until a plugin depends on it. It only exists inside that generated layout, though: an app that
// has not enabled Swift Package Manager never gets one, and declaring it unconditionally makes
// the manifest unresolvable there -- "the package at .../FlutterFramework cannot be accessed".
// So depend on it only when it is there.
let flutterFrameworkPath = URL(fileURLWithPath: #filePath)
    .deletingLastPathComponent()
    .deletingLastPathComponent()
    .appendingPathComponent("FlutterFramework")

let hasFlutterFramework = FileManager.default.fileExists(atPath: flutterFrameworkPath.path)

let flutterFrameworkDependency: [Package.Dependency] =
    hasFlutterFramework ? [.package(name: "FlutterFramework", path: "../FlutterFramework")] : []

let flutterFrameworkProduct: [Target.Dependency] =
    hasFlutterFramework ? [.product(name: "FlutterFramework", package: "FlutterFramework")] : []

let package = Package(
    name: "daily_flutter",
    platforms: [
        .iOS(.v14)
    ],
    products: [
        .library(name: "daily-flutter", targets: ["daily_flutter"])
    ],
    dependencies: [
        // daily-ios, published as a binary xcframework. Xcode embeds and signs a package's binary
        // dependency itself; the podspec needs vendored_frameworks for the same thing.
        //
        // Exactly the pinned release, as the podspec downloads it. `from:` would accept any later
        // 0.x release, and a Swift Package Manager app could then get a different daily-ios
        // from the same plugin release than a CocoaPods one.
        .package(url: "https://github.com/daily-co/daily-client-ios", exact: dailyVersion),
        .package(path: "../FlutterFramework"),
    ] + flutterFrameworkDependency,
    targets: [
        .target(
            name: "daily_flutter",
            dependencies: [
                .product(name: "Daily", package: "daily-client-ios"),
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ] + flutterFrameworkProduct
        )
    ]
)
