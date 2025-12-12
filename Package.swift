// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "AngerManagementApp",
    platforms: [
        .iOS(.v17),
        .macOS(.v14),
    ],
    products: [
        .library(
            name: "AngerManagementApp",
            targets: ["AngerManagementApp"]
        )
    ],
    dependencies: [
        // Skip framework for Android compatibility
        .package(url: "https://github.com/skiptools/skip.git", from: "0.7.0"),
        // OpenAI SDK
        .package(url: "https://github.com/MacPaw/OpenAI.git", from: "0.2.0"),
    ],
    targets: [
        .target(
            name: "AngerManagementApp",
            dependencies: [
                .product(name: "OpenAI", package: "OpenAI")
            ],
            plugins: [
                .plugin(name: "skipstone", package: "skip")
            ]
        ),
        .testTarget(
            name: "AngerManagementAppTests",
            dependencies: ["AngerManagementApp"]
        ),
    ]
)
