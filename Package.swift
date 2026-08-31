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
        .package(url: "https://github.com/admost/AMR-IOS-SDK.git", from: "1.6.0-beta.1"),
        .package(url: "https://github.com/Mintegral-official/MintegralAdSDK-Swift-Package.git", exact: "8.1.6")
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
            url: "https://github.com/admost/AMR-IOS-ADAPTER-MINTEGRAL/releases/download/8.1.6/AMRAdapterMintegral.xcframework.zip",
            checksum: "655e538c70ee502e708b6706ccfbfe3b90371b5a51ef4e217b26536785006912"
        )
    ]
)
