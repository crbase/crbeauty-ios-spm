// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "crbeauty-ios-spm",
    platforms: [
        .iOS("9.0")
    ],
    products: [
        .library(
            name: "CRBeauty",
            targets: [
                "CRBeauty",
                "vnn_core_ios",
                "vnn_face_ios",
                "vnn_kit_ios"
            ]
        )
    ],
    targets: [
        .binaryTarget(
            name: "CRBeauty",
            url: "https://github.com/crbase/crbeauty-ios-spm/releases/download/1.1.0/CRBeauty.xcframework.zip",
            checksum: "8a990c2c5761e29db3befd9c7afe44acfcd4bf01fa1f8809261070920c16a739"
        ),
        .binaryTarget(
            name: "vnn_core_ios",
            url: "https://github.com/crbase/crbeauty-ios-spm/releases/download/1.1.0/vnn_core_ios.xcframework.zip",
            checksum: "7ee2c91acc9bfc4fe6a877daa356473b4e6be6e1ce2924f10abd532a00d72e52"
        ),
        .binaryTarget(
            name: "vnn_face_ios",
            url: "https://github.com/crbase/crbeauty-ios-spm/releases/download/1.1.0/vnn_face_ios.xcframework.zip",
            checksum: "4ceb1b85580cc203629a27a3f4bc462d46d0730f4d34e6d2c98488b91d3d820c"
        ),
        .binaryTarget(
            name: "vnn_kit_ios",
            url: "https://github.com/crbase/crbeauty-ios-spm/releases/download/1.1.0/vnn_kit_ios.xcframework.zip",
            checksum: "d4b33719cd7ee3382c5bbe521577e8bc6e7d6aca51edacb26ec206657a9c73cc"
        )
    ]
)
