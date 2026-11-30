// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "zy_banbif_bio_lib_ios_spm",

    defaultLocalization: "es",

    platforms: [
        .iOS(.v15)
    ],

    products: [
        .library(
            name: "zy_banbif_bio_lib_ios_spm",
            targets: [
                "zy_banbif_bio_lib_ios",
                "zy_banbif_bio_lib_ios_spm_wrapper"
            ]
        )
    ],

    dependencies: [
        // Librería UI Banbif (incluye Lottie)
        .package(
            url: "https://github.com/ZY-BANBIF/zy_banbif_lib_ui_ios_spm.git",
            from: "1.0.27"
        ),

        // Librería Facial Banbif
        .package(
            url: "https://github.com/ZY-BANBIF/zy_lib_face_ios_spm_banbif.git",
            from: "1.0.7"
        ),

        // Librería Facial PDV Idemia
        .package(
            url: "https://github.com/ZY-IDEMIA/zy_lib_pdv_zytrust_ios_spm.git",
            from: "1.0.0"
        ),

        // Librería OCR Banbif
        .package(
            url: "https://github.com/ZY-BANBIF/zy_lib_regula_ocr_ios_spm_banbif.git",
            from: "1.0.3"
        ),

        // JWT Decode
        .package(
            url: "https://github.com/auth0/JWTDecode.swift.git",
            from: "3.1.0"
        ),

        // CryptoSwift
        .package(
            url: "https://github.com/krzyzanowskim/CryptoSwift.git",
            from: "1.8.0"
        ),

        // NewRelicAgent
        .package(
            url: "https://github.com/newrelic/newrelic-ios-agent-spm",
            from: "7.5.0"
        )
    ],

    targets: [
        // XCFramework BIO alojado en Artifactory
        .binaryTarget(
            name: "zy_banbif_bio_lib_ios",
            url: "https://repo.zytrust.com/artifactory/zy-mobile-maven/spm/banbif/biolib/1.0.10/zy_banbif_bio_lib_ios.xcframework.zip",
            checksum: "af1d28c207980b14ea80e5ddd7ae3fdd58d69ef10f5a394ea70038e0471b98d9"
        ),

        // Target intermediario
        .target(
            name: "zy_banbif_bio_lib_ios_spm_wrapper",
            dependencies: [
                .product(
                    name: "zy_banbif_lib_ui_ios_spm",
                    package: "zy_banbif_lib_ui_ios_spm"
                ),
                .product(
                    name: "zy_lib_face_ios_spm_banbif",
                    package: "zy_lib_face_ios_spm_banbif"
                ),
                .product(
                    name: "zy_lib_pdv_zytrust_ios_spm",
                    package: "zy_lib_pdv_zytrust_ios_spm"
                ),
                .product(
                    name: "zy_lib_regula_ocr_ios_spm_banbif",
                    package: "zy_lib_regula_ocr_ios_spm_banbif"
                ),
                .product(
                    name: "JWTDecode",
                    package: "jwtdecode.swift"
                ),
                .product(
                    name: "CryptoSwift",
                    package: "cryptoswift"
                ),
                .product(
                    name: "NewRelic",
                    package: "newrelic-ios-agent-spm"
                )
            ],
            path: "Sources/Wrapper"
        )
    ]
)
