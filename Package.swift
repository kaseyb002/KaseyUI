// swift-tools-version: 6.2

import PackageDescription

let package = Package(
    name: "KaseyUI",
    platforms: [
        .iOS(.v17),
        .macOS(.v10_15),
        .tvOS(.v13),
        .watchOS(.v6),
    ],
    products: [
        .library(
            name: "KaseyUI",
            targets: ["KaseyUI"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/kaseyb002/HUDKit-ios", branch: "main"),
        .package(url: "https://github.com/kaseyb002/KaseyExtensions", branch: "main"),
        .package(url: "https://github.com/kaseyb002/KaseyHTTP", branch: "main"),
        .package(url: "https://github.com/kaseyb002/KaseyImageLoader", branch: "main"),
        .package(url: "https://github.com/kaseyb002/ToastKit-ios", branch: "main"),
        .package(url: "https://github.com/kean/Nuke", branch: "main"),
        .package(url: "https://github.com/SDWebImage/SDWebImageSwiftUI.git", from: "3.0.0"),
    ],
    targets: [
        .target(
            name: "KaseyUI",
            dependencies: [
                .product(name: "HUDKit", package: "HUDKit-ios"),
                .product(name: "KaseyExtensions", package: "KaseyExtensions"),
                .product(name: "KaseyHTTP", package: "KaseyHTTP"),
                .product(name: "KaseyImageLoader", package: "KaseyImageLoader"),
                .product(name: "Nuke", package: "Nuke"),
                .product(name: "NukeUI", package: "Nuke"),
                .product(name: "ToastKit", package: "ToastKit-ios"),
                .product(name: "SDWebImageSwiftUI", package: "SDWebImageSwiftUI"),
            ],
        ),
        .testTarget(
            name: "KaseyUITests",
            dependencies: ["KaseyUI"]
        ),
    ]
)
