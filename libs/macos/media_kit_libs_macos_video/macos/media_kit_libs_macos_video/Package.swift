// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "media_kit_libs_macos_video",
    platforms: [
        .macOS("12.0")
    ],
    products: [
        .library(name: "media-kit-libs-macos-video", targets: ["media_kit_libs_macos_video", "libmpv"]),
        .library(name: "Mpv", targets: ["libmpv"])
    ],
    dependencies: [],
    targets: [
        .binaryTarget(
            name: "libmpv",
            url: "https://github.com/gaoxing64/libmpv-scripts/releases/download/video-pilot-r31-apple/libmpv_video_macos.xcframework.zip",
            checksum: "2dca4c137b648d11c908c4475f6a4a40b3a57a38e154312416420335749d96db"
        ),
        .target(
            name: "media_kit_libs_macos_video",
            dependencies: [.target(name: "libmpv")],
            resources: [
                .process("PrivacyInfo.xcprivacy")
            ]
        )
    ]
)
