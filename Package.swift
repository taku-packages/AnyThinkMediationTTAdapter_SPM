// swift-tools-version:5.6
import PackageDescription

let package = Package(
    name: "AnyThinkMediationTTAdapter",
    platforms: [.iOS(.v12)],
    products: [
        .library(
            name: "AnyThinkMediationTTAdapter",
            targets: ["AnyThinkMediationTTAdapterTarget"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/taku-packages/AnyThinkiOS_SPM.git", from: "6.5.60"),
        .package(url: "https://github.com/volcengine/Ads-CN.git", exact: "8.0.2")
    ],
    targets: [
        .binaryTarget(
            name: "AnyThinkTTAdapter",
            url: "https://topon-sdk-release.oss-accelerate.aliyuncs.com/AnyThink_Release/iosnetwork_2/AnyThinkTTAdapter/8.0.2.2.0/AnyThinkTTAdapter-8.0.2.2.0.zip",
            checksum: "TODO_CHECKSUM"
        ),
        .target(
            name: "AnyThinkMediationTTAdapterTarget",
            dependencies: [
                "AnyThinkTTAdapter",
                .product(name: "AnyThinkiOS", package: "AnyThinkiOS_SPM"),
                .product(name: "BUAdSDK", package: "Ads-CN")
            ],
            path: "Sources/AnyThinkMediationTTAdapterTarget"
        )
    ]
)
