// swift-tools-version: 6.3
// The swift-tools-version declares the minimum version of Swift required to build this package.
// ===----------------------------------------------------------------------=== //
//
// This source file is part of the SwiftCoWOptimization open source project
//
// Copyright © 2026 Junfeng Zhang and the SwiftCoWOptimization project authors
// Licensed under Apache License v2.0
//
// See https://www.apache.org/licenses/LICENSE-2.0 for license information
//
// SPDX-License-Identifier: Apache-2.0
//
// ===----------------------------------------------------------------------=== //

import CompilerPluginSupport
import PackageDescription

let package = Package(
  name: "swift-cow-optimization",
  platforms: [
    .iOS(.v13),
    .macOS(.v10_15),
    .tvOS(.v13),
    .watchOS(.v6),
    .macCatalyst(.v13),
  ],
  products: [
    // Products define the executables and libraries a package produces, making them visible to other packages.
    .library(
      name: "CoWOptimization",
      targets: ["CoWOptimization"]
    )
  ],
  dependencies: [
    .package(url: "https://github.com/swiftlang/swift-syntax.git", from: "605.0.0-latest")
  ],
  targets: [
    // Targets are the basic building blocks of a package, defining a module or a test suite.
    // Targets can depend on other targets in this package and products from dependencies.
    .macro(
      name: "CoWOptimizationMacros",
      dependencies: [
        .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
        .product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
      ]
    ),
    .target(
      name: "CoWOptimization",
      dependencies: ["CoWOptimizationMacros"]
    ),
    .testTarget(
      name: "CoWOptimizationMacrosTests",
      dependencies: [
        "CoWOptimizationMacros",
        .product(name: "SwiftSyntaxMacrosGenericTestSupport", package: "swift-syntax"),
      ]
    ),
  ]
)
