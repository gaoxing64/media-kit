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
            url: "https://github.com/gaoxing64/libmpv-scripts/releases/download/video-pilot-r31-apple-r2/libmpv_video_ios.xcframework.zip",
            checksum: "3ef5a8b0f6e5280e6a93a8d4f2cf4b331c937cfb0441db9eee5d929e025d0ecb"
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
