//
//  Bundle+Ada.swift
//  EmbedFramework
//
//  Resolves the bundle that holds AdaEmbedFramework's resources
//  (storyboard, asset catalog) across every integration method:
//  Swift Package Manager, CocoaPods, Carthage, and manual import.
//

import Foundation

extension Bundle {
    /// The bundle containing AdaEmbedFramework's resources.
    ///
    /// - Under SPM, resources live in the generated `Bundle.module`.
    /// - Under CocoaPods/Carthage, they live in a nested
    ///   `AdaEmbedFramework.bundle` inside the framework bundle.
    /// - When manually imported, they sit directly in the framework bundle.
    static let ada: Bundle = {
        #if SWIFT_PACKAGE
        return Bundle.module
        #else
        let moduleName = String(reflecting: BundleToken.self)
            .components(separatedBy: ".")
            .first
        let bundle = Bundle(for: BundleToken.self)
        guard
            let moduleName = moduleName,
            let path = bundle.path(forResource: moduleName, ofType: "bundle"),
            let subbundle = Bundle(path: path)
        else { return bundle }
        return subbundle
        #endif
    }()
}

// MARK: -

private final class BundleToken {}
