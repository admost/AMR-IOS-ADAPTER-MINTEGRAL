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
        .package(url: "https://github.com/Mintegral-official/MintegralAdSDK-Swift-Package.git", exact: "8.0.8")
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
            url: "https://github.com/admost/AMR-IOS-ADAPTER-MINTEGRAL/releases/download/8.0.8/AMRAdapterMintegral.xcframework.zip",
            checksum: "ad3c2a05c5776de3af6d242513acd07a24cde901f8adb130dd089e6910c5b1b9"
        )
    ]
)
