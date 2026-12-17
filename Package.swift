// swift-tools-version: 6.0
// This is a Skip (https://skip.tools) package.
import PackageDescription

let package = Package(
    name: "skipapp-fireside-fuse",
    defaultLocalization: "en",
    platforms: [.iOS(.v17), .macOS(.v14), .tvOS(.v17), .watchOS(.v10), .macCatalyst(.v17)],
    products: [
        .library(name: "FireSideFuse", type: .dynamic, targets: ["FireSideFuse"]),
        .library(name: "FireSideFuseModel", type: .dynamic, targets: ["FireSideFuseModel"]),
    ],
    dependencies: [
        .package(url: "https://github.com/skiptools/skip.git", from: "1.6.0"),
        .package(url: "https://github.com/skiptools/skip-fuse-ui.git", from: "1.0.0"),
        .package(url: "https://github.com/skiptools/skip-fuse.git", from: "1.0.2"),
        .package(url: "https://github.com/skiptools/skip-model.git", from: "1.5.0"),
        .package(url: "https://github.com/skiptools/skip-firebase.git", "0.9.0"..<"2.0.0")
    ],
    targets: [
        .target(name: "FireSideFuse", dependencies: [
            "FireSideFuseModel",
            .product(name: "SkipFuseUI", package: "skip-fuse-ui"),
            .product(name: "SkipFirebaseMessaging", package: "skip-firebase"),
        ], plugins: [.plugin(name: "skipstone", package: "skip")]),
        .target(name: "FireSideFuseModel", dependencies: [
            .product(name: "SkipFuse", package: "skip-fuse"),
            .product(name: "SkipModel", package: "skip-model"),
            .product(name: "SkipFirebaseFirestore", package: "skip-firebase"),
            .product(name: "SkipFirebaseAuth", package: "skip-firebase")
        ], plugins: [.plugin(name: "skipstone", package: "skip")]),
        .testTarget(name: "FireSideFuseModelTests", dependencies: [
            "FireSideFuseModel",
            .product(name: "SkipTest", package: "skip")
        ], plugins: [.plugin(name: "skipstone", package: "skip")]),
    ]
)
