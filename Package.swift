// swift-tools-version:5.5
import PackageDescription

let package = Package(
    name: "gr4vy-ios",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "gr4vy-ios", targets: ["gr4vy_ios"]),
    ],
    targets: [
        .target(
            name: "gr4vy_ios",
            path: "gr4vy-iOS",
            exclude: ["gr4vy_iOS.h"],
            resources: [.process("Assets.xcassets")]
        ),
    ]
)
