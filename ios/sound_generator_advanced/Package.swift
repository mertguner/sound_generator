// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "sound_generator_advanced",
    platforms: [
        .iOS("13.0")
    ],
    products: [
        .library(name: "sound-generator-advanced", targets: ["sound_generator_advanced"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework"),
        .package(url: "https://github.com/AudioKit/AudioKit.git", from: "5.6.0"),
        .package(url: "https://github.com/AudioKit/SoundpipeAudioKit.git", from: "5.6.0"),
    ],
    targets: [
        .target(
            name: "sound_generator_advanced",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                .product(name: "AudioKit", package: "AudioKit"),
                .product(name: "SoundpipeAudioKit", package: "SoundpipeAudioKit"),
            ],
            resources: [
                .process("PrivacyInfo.xcprivacy"),
            ]
        )
    ]
)
