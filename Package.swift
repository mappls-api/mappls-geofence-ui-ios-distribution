// swift-tools-version:5.3
import PackageDescription

let package = Package(
    name: "MapplsGeofenceUI",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "MapplsGeofenceUI",
            targets: ["MapplsGeofenceUIWrapper"])
    ],
    dependencies: [
        .package(url: "https://github.com/mappls-api/mappls-api-core-ios-distribution.git", from: "2.0.4"),
        .package(url: "https://github.com/mappls-api/mappls-api-kit-ios-distribution.git", from: "3.0.0"),
        .package(url: "https://github.com/mappls-api/mappls-map-ios-distribution.git", from: "6.0.0")
    ],
    targets: [
        .binaryTarget(
            name: "MapplsGeofenceUI",
            url: "https://mmi-api-team.s3.amazonaws.com/mappls-sdk-ios/mappls-geofence-ui/MapplsGeofenceUI.xcframework-2.0.0.zip",
            checksum: "a6629b5c2b580f4b23d77439c3f7223f76fb08a3e4a0c1b04d8c8161f18b8f9f"
        ),
        .target(
            name: "MapplsGeofenceUIWrapper",
            dependencies: [
                "MapplsGeofenceUI",
                .product(name: "MapplsAPICore", package: "mappls-api-core-ios-distribution"),
                .product(name: "MapplsAPIKit", package: "mappls-api-kit-ios-distribution"),
                .product(name: "MapplsMap", package: "mappls-map-ios-distribution")
            ]
        ),
    ]
)
