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

import SwiftCompilerPlugin
import SwiftSyntaxMacros

@main
struct MacrosPlugin: CompilerPlugin {

  var providingMacros: [any Macro.Type] {
    [
      CoWOptimizationMacro.self,
      CoWOptimizationIgnoredMacro.self,
      CoWOptimizationTrackedMacro.self,
    ]
  }
}
