import SwiftUI

// MARK: - Tailwind Font System
public struct TailwindFont {
    // Font sizes based on Tailwind's typography scale
    public static let xs: CGFloat = 12      // text-xs
    public static let sm: CGFloat = 14      // text-sm
    public static let base: CGFloat = 16    // text-base
    public static let lg: CGFloat = 18      // text-lg
    public static let xl: CGFloat = 20      // text-xl
    public static let xl2: CGFloat = 24     // text-2xl
    public static let xl3: CGFloat = 30     // text-3xl
    public static let xl4: CGFloat = 36     // text-4xl
    public static let xl5: CGFloat = 48     // text-5xl
    public static let xl6: CGFloat = 60     // text-6xl
    public static let xl7: CGFloat = 72     // text-7xl
    public static let xl8: CGFloat = 96     // text-8xl
    public static let xl9: CGFloat = 128    // text-9xl
}

// MARK: - Font Weight Extensions (using tw_ prefix to avoid conflicts)
public extension Font.Weight {
    static let tw_thin = Font.Weight.thin          // font-thin (100)
    static let tw_extraLight = Font.Weight.ultraLight // font-extralight (200)
    static let tw_light = Font.Weight.light        // font-light (300)
    static let tw_normal = Font.Weight.regular     // font-normal (400)
    static let tw_medium = Font.Weight.medium      // font-medium (500)
    static let tw_semibold = Font.Weight.semibold  // font-semibold (600)
    static let tw_bold = Font.Weight.bold          // font-bold (700)
    static let tw_extrabold = Font.Weight.heavy    // font-extrabold (800)
    static let tw_black = Font.Weight.black        // font-black (900)
}

// MARK: - Font Extensions
public extension Font {
    // Tailwind font size shortcuts
    static func textXs() -> Font { .system(size: TailwindFont.xs) }
    static func textSm() -> Font { .system(size: TailwindFont.sm) }
    static func textBase() -> Font { .system(size: TailwindFont.base) }
    static func textLg() -> Font { .system(size: TailwindFont.lg) }
    static func textXl() -> Font { .system(size: TailwindFont.xl) }
    static func text2Xl() -> Font { .system(size: TailwindFont.xl2) }
    static func text3Xl() -> Font { .system(size: TailwindFont.xl3) }
    static func text4Xl() -> Font { .system(size: TailwindFont.xl4) }
    static func text5Xl() -> Font { .system(size: TailwindFont.xl5) }
    static func text6Xl() -> Font { .system(size: TailwindFont.xl6) }
    static func text7Xl() -> Font { .system(size: TailwindFont.xl7) }
    static func text8Xl() -> Font { .system(size: TailwindFont.xl8) }
    static func text9Xl() -> Font { .system(size: TailwindFont.xl9) }
    
    // Font family shortcuts
    static func fontSans() -> Font { .system(.body, design: .default) }
    static func fontSerif() -> Font { .system(.body, design: .serif) }
    static func fontMono() -> Font { .system(.body, design: .monospaced) }
}
