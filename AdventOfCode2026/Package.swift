// swift-tools-version: 6.0

import PackageDescription

// The Makefile syncs this list with existing dayNN/swift/main.swift files.
let days = ["01"]

let package = Package(
    name: "AdventOfCode2026",
    products: days.map { day in
        .executable(name: "Day\(day)", targets: ["Day\(day)"])
    },
    dependencies: [.package(path: "../aoc-shared")],
    targets: days.map { day in
        .executableTarget(
            name: "Day\(day)",
            dependencies: [.product(name: "AoCHelpers", package: "aoc-shared")],
            path: "day\(day)/swift"
        )
    }
)
