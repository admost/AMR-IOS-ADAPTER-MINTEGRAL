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
        .package(url: "https://github.com/Mintegral-official/MintegralAdSDK-Swift-Package.git", exact: "8.1.7")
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
            url: "https://github.com/admost/AMR-IOS-ADAPTER-MINTEGRAL/releases/download/8.1.7/AMRAdapterMintegral.xcframework.zip",
            checksum: "0b9cb7f42ac9d6e7ac1e929dbad774a60a6d44e92c057b00dc69b2fa5468443d"
        )
    ]
)
