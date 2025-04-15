// swift-tools-version: 6.0
// The swift-tools-version declares the minimum version of Swift required to build this package.

// swift-tools-version:5.5
import PackageDescription

let package = Package(
    name: "iOS_Searchify",
    platforms: [
        .iOS(.v15) // Minimum supported iOS version
    ],
    products: [
        .library(
            name: "iOS_Searchify",
            targets: ["iOS_Searchify"]
        ),
    ],
    dependencies: [],
    targets: [
        .target(
            name: "iOS_Searchify",
            dependencies: []
        ),
        .testTarget(
            name: "iOS_SearchifyTests",
            dependencies: ["iOS_Searchify"]
        ),
    ]
)
