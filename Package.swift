// swift-tools-version: 6.3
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

// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
  name: "swift-cow-optimization",
  products: [
    // Products define the executables and libraries a package produces, making them visible to other packages.
    .library(
      name: "swift-cow-optimization",
      targets: ["swift-cow-optimization"]
    )
  ],
  targets: [
    // Targets are the basic building blocks of a package, defining a module or a test suite.
    // Targets can depend on other targets in this package and products from dependencies.
    .target(
      name: "swift-cow-optimization"
    ),
    .testTarget(
      name: "swift-cow-optimizationTests",
      dependencies: ["swift-cow-optimization"]
    ),
  ],
  swiftLanguageModes: [.v6]
)
