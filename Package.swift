// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "AMRAdapterMintegral",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "AMRAdapterMintegral",
            targets: ["AMRAdapterMintegral"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/admost/AMR-IOS-SDK.git", from: "1.5.84"),
        .package(url: "https://github.com/Mintegral-official/MintegralAdSDK-Swift-Package.git", exact: "8.1.9")
    ],
    targets: [
        .target(
            name: "AMRAdapterMintegral",
            dependencies: [
                "AMRAdapterMintegralLib",
                .product(name: "MintegralAdSDK", package: "MintegralAdSDK-Swift-Package"),
                .product(name: "AMRSDK", package: "AMR-IOS-SDK")
            ],
            path: "AMRAdapterMintegral",
            exclude: ["Libs"],
            linkerSettings: [
                .linkedLibrary("c++")
            ]
        ),
        .binaryTarget(
            name: "AMRAdapterMintegralLib",
            url: "https://github.com/admost/AMR-IOS-ADAPTER-MINTEGRAL/releases/download/8.1.9/AMRAdapterMintegral.xcframework.zip",
            checksum: "d223ef188537cf4dbf5afabcf5c5a2b06c61f573f83082925da6d0913f5a9b78"
        )
    ]
)
