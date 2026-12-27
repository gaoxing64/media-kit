// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "media_kit_libs_ios_video",
    platforms: [
        .iOS("15.0")
    ],
    products: [
        .library(name: "media-kit-libs-ios-video", targets: ["media_kit_libs_ios_video", "libmpv"]),
        .library(name: "Mpv", targets: ["libmpv"])
    ],
    dependencies: [],
    targets: [
        .binaryTarget(
            name: "libmpv",
            url: "https://github.com/gaoxing64/libmpv-scripts/releases/download/video-pilot-r31-apple/libmpv_video_ios.xcframework.zip",
            checksum: "481174b0f2edcbe612d92f3a82f5a18b8802e7343de8731e59d6fb016949cdf0"
        ),
        .target(
            name: "media_kit_libs_ios_video",
            dependencies: [.target(name: "libmpv")],
            resources: [
                .process("PrivacyInfo.xcprivacy")
            ]
        )
    ]
)
