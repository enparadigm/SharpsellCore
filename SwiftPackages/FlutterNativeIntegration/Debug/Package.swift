// swift-tools-version: 5.9
// sharpsell: single-package FlutterPluginRegistrant for Xcode
// Single-package registrant: plugins are targets, FlutterFramework appears once.
// Original Flutter output: Package.swift.flutter-generated

import PackageDescription

let package = Package(
    name: "FlutterPluginRegistrant",
    platforms: [
        .iOS("15.0")
    ],
    products: [
        .library(name: "FlutterPluginRegistrant", type: .static, targets: ["FlutterPluginRegistrant"]),
        .library(name: "quickjs-engine-native", type: .dynamic, targets: ["quickjs_engine_native"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "Packages/FlutterFramework"),
        .package(url: "https://github.com/daily-co/daily-client-ios", exact: "0.42.0"),
        .package(url: "https://github.com/firebase/firebase-ios-sdk", exact: "13.1.1"),
        .package(url: "https://github.com/apple/swift-collections.git", from: "1.2.1"),
        .package(url: "https://github.com/TimOliver/TOCropViewController.git", from: "3.2.0"),
        .package(url: "https://github.com/moengage/iOS-PluginBase.git", exact: "6.10.0"),
        .package(url: "https://github.com/getsentry/sentry-cocoa", exact: "9.31.0")
    ],
    targets: [
        .target(
            name: "FlutterPluginRegistrant",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                .target(name: "app_links"),
                .target(name: "appcheck"),
                .target(name: "audio_session"),
                .target(name: "camera_avfoundation"),
                .target(name: "connectivity_plus"),
                .target(name: "daily_flutter"),
                .target(name: "device_info_plus"),
                .target(name: "file_picker_darwin"),
                .target(name: "firebase_core"),
                .target(name: "firebase_core_objc"),
                .target(name: "flutter_contacts"),
                .target(name: "flutter_inappwebview_ios"),
                .target(name: "flutter_local_notifications"),
                .target(name: "flutter_web_auth_2"),
                .target(name: "flutter_webrtc"),
                .target(name: "fluttertoast"),
                .target(name: "geolocator_apple"),
                .target(name: "image_cropper"),
                .target(name: "image_gallery_saver_plus"),
                .target(name: "image_picker_ios"),
                .target(name: "just_audio"),
                .target(name: "livekit_client"),
                .target(name: "moengage_flutter_ios"),
                .target(name: "open_file_ios"),
                .target(name: "package_info_plus"),
                .target(name: "pdfx"),
                .target(name: "permission_handler_apple"),
                .target(name: "pointer_interceptor_ios"),
                .target(name: "printing"),
                .target(name: "quickjs_engine"),
                .target(name: "record_ios"),
                .target(name: "sentry_flutter"),
                .target(name: "sentry_flutter_objc"),
                .target(name: "share_plus"),
                .target(name: "shared_preferences_foundation"),
                .target(name: "sharpsell"),
                .target(name: "sqflite_darwin"),
                .target(name: "url_launcher_ios"),
                .target(name: "v_video_compressor"),
                .target(name: "video_player_avfoundation"),
                .target(name: "wakelock_plus"),
                .target(name: "webview_flutter_wkwebview"),
                .target(name: "objective_c"),
                .target(name: "sqlite3"),
                .target(name: "App"),
            ]
        ),
        .binaryTarget(
            name: "WebRTC",
            url: "https://github.com/webrtc-sdk/Specs/releases/download/144.7559.09/WebRTC.xcframework.zip",
            checksum: "8edb3c20a3f5cef76bfc77ec79d749f3a4ae644d099e466972fcd7312d32a854"
        ),
        .target(
            name: "app_links",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            path: "Packages/app_links/Sources/app_links",
            resources: [
                .process("PrivacyInfo.xcprivacy")
            ]
        ),
        .target(
            name: "appcheck",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            path: "Packages/appcheck/Sources/appcheck"
        ),
        .target(
            name: "audio_session",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            path: "Packages/audio_session/Sources/audio_session",
            cSettings: [
                .headerSearchPath("include/audio_session"),
                .define("AUDIO_SESSION_MICROPHONE", to: "0")
            ]
        ),
        .target(
            name: "camera_avfoundation",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            path: "Packages/camera_avfoundation/Sources/camera_avfoundation",
            resources: [
                .process("Resources")
            ]
        ),
        .target(
            name: "connectivity_plus",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            path: "Packages/connectivity_plus/Sources/connectivity_plus",
            resources: [
                .process("PrivacyInfo.xcprivacy")
            ]
        ),
        .target(
            name: "daily_flutter",
            dependencies: [
                .product(name: "Daily", package: "daily-client-ios"),
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            path: "Packages/daily_flutter/Sources/daily_flutter"
        ),
        .target(
            name: "device_info_plus",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            path: "Packages/device_info_plus/Sources/device_info_plus",
            resources: [
                .process("PrivacyInfo.xcprivacy")
            ],
            cSettings: [
                .headerSearchPath("include/device_info_plus")
            ]
        ),
        .target(
            name: "file_picker_darwin",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            path: "Packages/file_picker_darwin/Sources/file_picker_darwin",
            resources: [
                .process("PrivacyInfo.xcprivacy")
            ]
        ),
        .target(
            name: "firebase_core_objc",
            dependencies: [
                .product(name: "FirebaseInstallations", package: "firebase-ios-sdk"),
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            path: "Packages/firebase_core/Sources/firebase_core_objc",
            publicHeadersPath: "include",
            cSettings: [
                .headerSearchPath("include/firebase_core"),
                .headerSearchPath("include"),
                .define("LIBRARY_VERSION", to: "\"5.1.0\""),
                .define("LIBRARY_NAME", to: "\"flutter-fire-core\"")
            ]
        ),
        .target(
            name: "firebase_core",
            dependencies: [
                .target(name: "firebase_core_objc"),
                .product(name: "FirebaseCore", package: "firebase-ios-sdk"),
                .product(name: "FirebaseInstallations", package: "firebase-ios-sdk"),
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            path: "Packages/firebase_core/Sources/firebase_core",
            resources: [
                .process("Resources")
            ]
        ),
        .target(
            name: "flutter_contacts",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            path: "Packages/flutter_contacts/Sources/flutter_contacts",
            resources: [
                .process("PrivacyInfo.xcprivacy")
            ]
        ),
        .target(
            name: "flutter_inappwebview_ios",
            dependencies: [
                .product(name: "Collections", package: "swift-collections"),
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            path: "Packages/flutter_inappwebview_ios/Sources/flutter_inappwebview_ios",
            resources: [
                .process("Resources")
            ]
        ),
        .target(
            name: "flutter_local_notifications",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            path: "Packages/flutter_local_notifications/Sources/flutter_local_notifications",
            resources: [
                .process("PrivacyInfo.xcprivacy")
            ],
            cSettings: [
                .headerSearchPath("include/flutter_local_notifications")
            ]
        ),
        .target(
            name: "flutter_web_auth_2",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            path: "Packages/flutter_web_auth_2/Sources/flutter_web_auth_2"
        ),
        .target(
            name: "flutter_webrtc",
            dependencies: [
                .target(name: "WebRTC"),
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            path: "Packages/flutter_webrtc/Sources/flutter_webrtc",
            cSettings: [
                .headerSearchPath("include/flutter_webrtc")
            ],
            linkerSettings: [
                .linkedLibrary("c++")
            ]
        ),
        .target(
            name: "fluttertoast",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            path: "Packages/fluttertoast/Sources/fluttertoast",
            resources: [
                .process("PrivacyInfo.xcprivacy")
            ],
            cSettings: [
                .headerSearchPath("include/fluttertoast")
            ]
        ),
        .target(
            name: "geolocator_apple",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            path: "Packages/geolocator_apple/Sources/geolocator_apple",
            resources: [
                .process("PrivacyInfo.xcprivacy")
            ],
            publicHeadersPath: "include/geolocator_apple",
            cSettings: [
                .headerSearchPath("include/geolocator_apple"),
                .define("BYPASS_PERMISSION_LOCATION_ALWAYS", to: "0")
            ]
        ),
        .target(
            name: "image_cropper",
            dependencies: [
                .product(name: "TOCropViewController", package: "TOCropViewController"),
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            path: "Packages/image_cropper/Sources/image_cropper",
            cSettings: [
                .headerSearchPath("include/image_cropper")
            ]
        ),
        .target(
            name: "image_gallery_saver_plus",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            path: "Packages/image_gallery_saver_plus/Sources/image_gallery_saver_plus",
            resources: [
                .process("PrivacyInfo.xcprivacy")
            ]
        ),
        .target(
            name: "image_picker_ios",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            path: "Packages/image_picker_ios/Sources/image_picker_ios",
            exclude: ["include/image_picker_ios-umbrella.h", "include/ImagePickerPlugin.modulemap"],
            resources: [
                .process("Resources")
            ],
            cSettings: [
                .headerSearchPath("include/image_picker_ios")
            ]
        ),
        .target(
            name: "just_audio",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            path: "Packages/just_audio/Sources/just_audio",
            cSettings: [
                .headerSearchPath("include/just_audio")
            ]
        ),
        .target(
            name: "livekit_client",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                .target(name: "flutter_webrtc"),
                .target(name: "WebRTC"),
            ],
            path: "Packages/livekit_client/Sources/livekit_client"
        ),
        .target(
            name: "moengage_flutter_ios",
            dependencies: [
                .product(name: "MoEngagePluginBase", package: "iOS-PluginBase"),
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            path: "Packages/moengage_flutter_ios/Sources"
        ),
        .target(
            name: "open_file_ios",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            path: "Packages/open_file_ios/Sources/open_file_ios",
            cSettings: [
                .headerSearchPath("include/open_file_ios")
            ]
        ),
        .target(
            name: "package_info_plus",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            path: "Packages/package_info_plus/Sources/package_info_plus",
            resources: [
                .process("PrivacyInfo.xcprivacy")
            ],
            cSettings: [
                .headerSearchPath("include/package_info_plus")
            ]
        ),
        .target(
            name: "pdfx_messages",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            path: "Packages/pdfx/Sources/pdfx/messages",
            publicHeadersPath: "include",
            cSettings: [
                .headerSearchPath("include/pdfx_messages")
            ]
        ),
        .target(
            name: "pdfx",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                .target(name: "pdfx_messages"),
            ],
            path: "Packages/pdfx/Sources/pdfx",
            exclude: ["messages"]
        ),
        .target(
            name: "permission_handler_apple",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            path: "Packages/permission_handler_apple/Sources/permission_handler_apple",
            resources: [
                .process("PrivacyInfo.xcprivacy")
            ],
            publicHeadersPath: "include",
            cSettings: [
                .headerSearchPath("."),
                .headerSearchPath("strategies"),
                .headerSearchPath("util"),
                .headerSearchPath("include/permission_handler_apple"),
                .define("PERMISSION_EVENTS", to: "0"),
                .define("PERMISSION_EVENTS_FULL_ACCESS", to: "0"),
                .define("PERMISSION_REMINDERS", to: "0"),
                .define("PERMISSION_CONTACTS", to: "0"),
                .define("PERMISSION_CAMERA", to: "0"),
                .define("PERMISSION_MICROPHONE", to: "0"),
                .define("PERMISSION_SPEECH_RECOGNIZER", to: "0"),
                .define("PERMISSION_PHOTOS", to: "0"),
                .define("PERMISSION_PHOTOS_ADD_ONLY", to: "0"),
                .define("PERMISSION_LOCATION", to: "0"),
                .define("PERMISSION_LOCATION_WHENINUSE", to: "0"),
                .define("PERMISSION_LOCATION_ALWAYS", to: "0"),
                .define("PERMISSION_NOTIFICATIONS", to: "1"),
                .define("PERMISSION_MEDIA_LIBRARY", to: "0"),
                .define("PERMISSION_SENSORS", to: "0"),
                .define("PERMISSION_BLUETOOTH", to: "0"),
                .define("PERMISSION_APP_TRACKING_TRANSPARENCY", to: "0"),
                .define("PERMISSION_CRITICAL_ALERTS", to: "0"),
                .define("PERMISSION_ASSISTANT", to: "0")
            ]
        ),
        .target(
            name: "pointer_interceptor_ios",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            path: "Packages/pointer_interceptor_ios/Sources/pointer_interceptor_ios",
            resources: [
                .process("PrivacyInfo.xcprivacy")
            ]
        ),
        .target(
            name: "printing",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            path: "Packages/printing/Sources/printing"
        ),
        .target(
            name: "quickjs_engine",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                .target(name: "quickjs_engine_native"),
            ],
            path: "Packages/quickjs_engine/Sources/quickjs_engine"
        ),
        .target(
            name: "record_ios",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            path: "Packages/record_ios/Sources/record_ios",
            resources: [
                .process("Resources")
            ]
        ),
        .target(
            name: "sentry_flutter",
            dependencies: [
                .target(name: "sentry_flutter_objc"),
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                .product(name: "Sentry", package: "sentry-cocoa"),
            ],
            path: "Packages/sentry_flutter/Sources/sentry_flutter"
        ),
        .target(
            name: "sentry_flutter_objc",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                .product(name: "Sentry", package: "sentry-cocoa"),
            ],
            path: "Packages/sentry_flutter/Sources/sentry_flutter_objc"
        ),
        .target(
            name: "share_plus",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            path: "Packages/share_plus/Sources/share_plus",
            resources: [
                .process("PrivacyInfo.xcprivacy")
            ],
            cSettings: [
                .headerSearchPath("include/share_plus")
            ]
        ),
        .target(
            name: "shared_preferences_foundation",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            path: "Packages/shared_preferences_foundation/Sources/shared_preferences_foundation",
            resources: [
                .process("Resources")
            ]
        ),
        .target(
            name: "sharpsell",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            path: "Packages/sharpsell/Sources/sharpsell",
            exclude: ["SharpsellPlugin.m"],
            linkerSettings: [
                .linkedFramework("CoreTelephony"),
                .linkedFramework("MessageUI")
            ]
        ),
        .target(
            name: "sqflite_darwin",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            path: "Packages/sqflite_darwin/Sources/sqflite_darwin",
            resources: [
                .process("Resources")
            ],
            cSettings: [
                .headerSearchPath("include/sqflite_darwin")
            ]
        ),
        .target(
            name: "url_launcher_ios",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            path: "Packages/url_launcher_ios/Sources/url_launcher_ios",
            resources: [
                .process("Resources")
            ]
        ),
        .target(
            name: "v_video_compressor",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            path: "Packages/v_video_compressor/Sources/v_video_compressor",
            resources: [
                .process("PrivacyInfo.xcprivacy")
            ]
        ),
        .target(
            name: "video_player_avfoundation",
            dependencies: [
                .target(name: "video_player_avfoundation_objc"),
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            path: "Packages/video_player_avfoundation/Sources/video_player_avfoundation",
            resources: [
                .process("Resources")
            ]
        ),
        .target(
            name: "video_player_avfoundation_objc",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                .target(name: "video_player_avfoundation_ios"),
            ],
            path: "Packages/video_player_avfoundation/Sources/video_player_avfoundation_objc",
            cSettings: [
                .headerSearchPath("include/video_player_avfoundation")
            ]
        ),
        .target(
            name: "video_player_avfoundation_ios",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            path: "Packages/video_player_avfoundation/Sources/video_player_avfoundation_ios",
            cSettings: [
                .headerSearchPath("../video_player_avfoundation_objc/include/video_player_avfoundation_objc")
            ]
        ),
        .target(
            name: "wakelock_plus",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            path: "Packages/wakelock_plus/Sources/wakelock_plus",
            resources: [
                .process("Resources")
            ],
            cSettings: [
                .headerSearchPath("include/wakelock_plus")
            ]
        ),
        .target(
            name: "webview_flutter_wkwebview",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            path: "Packages/webview_flutter_wkwebview/Sources/webview_flutter_wkwebview",
            resources: [
                .process("Resources")
            ]
        ),
        .target(
            name: "quickjs_engine_native",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
            ],
            path: "Packages/quickjs_engine/quickjs_engine_native/Sources/quickjs_engine_native",
            cSettings: [
                .define("NDEBUG")
            ],
            cxxSettings: [
                .define("NDEBUG")
            ]
        ),
        .binaryTarget(
            name: "objective_c",
            path: "Frameworks/NativeAssets/objective_c.xcframework"
        ),
        .binaryTarget(
            name: "sqlite3",
            path: "Frameworks/NativeAssets/sqlite3.xcframework"
        ),
        .binaryTarget(
            name: "App",
            path: "Frameworks/App.xcframework"
        )
    ]
)
