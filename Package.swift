// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "MapplsGeofenceUI",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "MapplsGeofenceUI",
            targets: ["MapplsGeofenceUI"]
        )
    ],
    targets: [
        .binaryTarget(
            name: "MapplsGeofenceUI",
            url: "https://mmi-api-team.s3.amazonaws.com/mappls-sdk-ios/mappls-geofence-ui/MapplsGeofenceUI.xcframework-2.0.1.zip",
            checksum: "8ffc5b2c9c276bfc12f7a9275df37e3094764dd34197196ac6053ab09f24a291"
        )
    ]
)
