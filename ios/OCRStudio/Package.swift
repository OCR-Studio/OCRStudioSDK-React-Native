// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "OCRStudio",
    platforms: [.iOS(.v12)],
    products: [
        .library(
            name: "OCRStudioKit",
            targets: ["OCRStudioKit"]
        ),
        .library(
            name: "OCRStudioCore",
            targets: ["OCRStudioCore"]
        ),
    ],
    targets: [
        .target(
            name: "OCRStudioKit",
            dependencies: ["OCRStudioCore"],
            path: "Sources/OCRStudioKit",
            publicHeadersPath: "include",
            linkerSettings: [
                .linkedFramework("AVFoundation"),
                .linkedFramework("CoreMedia"),
                .linkedFramework("CoreVideo"),
                .linkedFramework("UIKit"),
                .linkedFramework("Foundation")
            ]
        ),
        .target(
            name: "OCRStudioCore",
            dependencies: ["OCRStudioBinary"],
            path: "Sources/OCRStudioCore",
            publicHeadersPath: "include",
            linkerSettings: [
                .linkedFramework("AVFoundation"),
                .linkedFramework("CoreFoundation"),
                .linkedFramework("CoreGraphics"),
                .linkedFramework("CoreMedia"),
                .linkedFramework("CoreVideo"),
                .linkedFramework("Foundation"),
                .linkedFramework("UIKit")
            ]
        ),
        .binaryTarget(
            name: "OCRStudioBinary",
            path: "Sources/ocrstudiosdk.xcframework"
        ),
    ],
    cxxLanguageStandard: .cxx17
)
