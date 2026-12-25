// swift-tools-version: 5.9
import PackageDescription

let package = Package(
  name: "AdSurgeADNAdapterForAdMob",
  platforms: [
    .iOS(.v12)
  ],
  products: [
    .library(
      name: "AdSurgeADNAdapterForAdMob",
      targets: ["AdSurgeADNAdapterForAdMobTarget"]
    )
  ],
  dependencies: [
    .package(url: "https://github.com/ODCFrontend/adsurge-adn-ios.git", exact: "2.1.0"),
    .package(
      url: "https://github.com/googleads/swift-package-manager-google-mobile-ads.git",
      "12.0.0"..<"99.0.0"),
  ],
  targets: [
    .target(
      name: "AdSurgeADNAdapterForAdMobTarget",
      dependencies: [
        .target(name: "AdSurgeADNAdapterForAdMob"),
        .product(name: "AdSurgeSDK", package: "adsurge-adn-ios"),
        .product(name: "GoogleMobileAds", package: "swift-package-manager-google-mobile-ads"),
      ],
      path: "AdSurgeADNAdapterForAdMobTarget"
    ),
    .binaryTarget(
      name: "AdSurgeADNAdapterForAdMob",
      url:
        "https://github.com/ODCFrontend/adsurge-admob-adapter-ios/releases/download/2.1.0/AdSurgeADNAdapterForAdMob.zip",
      checksum: "ea79c43224201186d19c0c8c4a1047edf3d590200582d82f93818eff6970fcbc"
    ),
  ]
)
