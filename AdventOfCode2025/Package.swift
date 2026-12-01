// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "AdventOfCode2025",
    platforms: [
        .macOS(.v13)
    ],
    targets: [
        .executableTarget(name: "AdventOfCode2025"),
        .testTarget(
            name: "AdventOfCodeTests",
            dependencies: ["AdventOfCode2025"]
        )
    ]
)
