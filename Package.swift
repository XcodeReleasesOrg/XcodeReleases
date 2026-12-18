// swift-tools-version: 6.0
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "XcodeReleases",
    // The first releases with `CodingKeyRepresentable`, which `Checksum` needs so that
    // `Link.checksums` is encoded and decoded as a JSON object.
    platforms: [
        .macOS("12.3"),
        .iOS("15.4"),
        .tvOS("15.4"),
        .watchOS("8.5"),
        .visionOS(.v1),
    ],
    products: [
        .library(name: "XcodeReleases", targets: ["XcodeReleases"]),
    ],
    dependencies: [
        .package(url: "https://github.com/apple/swift-docc-plugin", from: "1.0.0")
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        
        .target(name: "XcodeReleases"),
        
        .testTarget(name: "XcodeReleasesTests", dependencies: ["XcodeReleases"]),
    ]
)
