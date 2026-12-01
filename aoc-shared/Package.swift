// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "AoCShared",
    products: [
        .library(name: "AoCHelpers", targets: ["AoCHelpers"])
    ],
    targets: [
        .target(name: "AoCHelpers")
    ]
)
