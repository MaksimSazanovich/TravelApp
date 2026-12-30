// swift-tools-version: 6.3

import PackageDescription

let package = Package(
    name: "Profile",
    platforms: [.iOS(.v26)],
    products: [
        .library(
            name: "Profile",
            targets: ["Profile"]
        ),
    ],
    dependencies: [
        .package(path: "../ProfileInterface")
    ],
    targets: [
        .target(
            name: "Profile",
            dependencies: ["ProfileInterface"]
        ),
    ],
    swiftLanguageModes: [.v6]
)
