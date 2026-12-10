// swift-tools-version:5.7
import PackageDescription

// MARK: - Product Name

private enum ProductName {
    static let adPieX = "spm-adpie-x-framework"
}

// MARK: - Target Names

private enum TargetName {
    static let support = "spm-adpie-x-framework-target"
    static let binary = "AdPieXFramework"
}

// MARK: - Release Info

private enum Release {
    static let tag = "1.0.8"
    static let asset = "AdPieXFramework.xcframework.zip"
    static let assetURL = "https://github.com/adxcorp/adpiex-ios-sdk/releases/download/\(tag)/\(asset)"
    static let checksum = "501d5ff04c8109884f1d518542d5e5955bca462d16fbda6ac040b2dac90c8914"
}

// MARK: - Package

let package = Package(
    name: ProductName.adPieX,
    defaultLocalization: "en",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: ProductName.adPieX, targets: [TargetName.support]),
    ],
    targets: [
        .binaryTarget(
            name: TargetName.binary,
            url: Release.assetURL,
            checksum: Release.checksum
        ),
        .target(
            name: TargetName.support,
            dependencies: [.byName(name: TargetName.binary)],
            path: "AdPieXSDK/Dependency"
        ),
    ]
)
