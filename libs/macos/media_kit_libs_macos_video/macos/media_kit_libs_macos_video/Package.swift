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
            url: "https://github.com/gaoxing64/libmpv-scripts/releases/download/video-pilot-r31-apple-r2/libmpv_video_macos.xcframework.zip",
            checksum: "62b6b1bf526a646bffbff9817472128295074627d75824f7e97939536d3ca41a"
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
