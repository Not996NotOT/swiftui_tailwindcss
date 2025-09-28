// SwiftUI TailwindCSS - A TailwindCSS-inspired styling system for SwiftUI
// Bringing utility-first CSS concepts to SwiftUI development

import SwiftUI

// Re-export all public APIs
@_exported import struct SwiftUI.Color
@_exported import struct SwiftUI.Font

// MARK: - Main Library Entry Point
public struct SwiftUITailwind {
    public static let version = "1.0.0"
    
    public static func configure() {
        // Future configuration options can go here
        print("SwiftUI TailwindCSS v\(version) initialized")
    }
}
