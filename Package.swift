// swift-tools-version:5.5
import PackageDescription

// Generated from AdaEmbedFramework.podspec (version 1.8.0).
// The target is named "AdaEmbedFramework" so it matches the
// customModule="AdaEmbedFramework" references inside the storyboard.
let package = Package(
    name: "AdaEmbedFramework",
    // podspec declares ios 10.0; SPM resource bundles are only reliable on iOS 11+.
    platforms: [
        .iOS(.v11)
    ],
    products: [
        .library(
            name: "AdaEmbedFramework",
            targets: ["AdaEmbedFramework"]
        )
    ],
    targets: [
        .target(
            name: "AdaEmbedFramework",
            // Mirrors podspec source_files = "EmbedFramework/**/*.swift"
            path: "EmbedFramework",
            // Non-Swift files that are not part of the shipped resources.
            exclude: [
                "Info.plist",
                "EmbedFramework.h",
                "AdaEmbed.html",
                "EmbedTest.html",
                "EmbedView.xib",
                "OfflineView.xib",
                "View.xib",
                "en.lproj"
            ],
            // Mirrors podspec resource_bundles (xcassets + storyboard).
            resources: [
                .process("Assets.xcassets"),
                .process("AdaWebHostViewController.storyboard")
            ]
            // Swift 5 language mode (podspec swift_version = '5.0') is the
            // default for swift-tools-version:5.5, so no extra setting is needed.
        )
    ]
)
