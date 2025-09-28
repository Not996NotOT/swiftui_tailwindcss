import SwiftUI

// MARK: - Tailwind Spacing System
public struct TailwindSpacing {
    // Spacing values based on Tailwind's spacing scale (4px base unit)
    public static let px: CGFloat = 1
    public static let _0: CGFloat = 0
    public static let _0_5: CGFloat = 2
    public static let _1: CGFloat = 4
    public static let _1_5: CGFloat = 6
    public static let _2: CGFloat = 8
    public static let _2_5: CGFloat = 10
    public static let _3: CGFloat = 12
    public static let _3_5: CGFloat = 14
    public static let _4: CGFloat = 16
    public static let _5: CGFloat = 20
    public static let _6: CGFloat = 24
    public static let _7: CGFloat = 28
    public static let _8: CGFloat = 32
    public static let _9: CGFloat = 36
    public static let _10: CGFloat = 40
    public static let _11: CGFloat = 44
    public static let _12: CGFloat = 48
    public static let _14: CGFloat = 56
    public static let _16: CGFloat = 64
    public static let _20: CGFloat = 80
    public static let _24: CGFloat = 96
    public static let _28: CGFloat = 112
    public static let _32: CGFloat = 128
    public static let _36: CGFloat = 144
    public static let _40: CGFloat = 160
    public static let _44: CGFloat = 176
    public static let _48: CGFloat = 192
    public static let _52: CGFloat = 208
    public static let _56: CGFloat = 224
    public static let _60: CGFloat = 240
    public static let _64: CGFloat = 256
    public static let _72: CGFloat = 288
    public static let _80: CGFloat = 320
    public static let _96: CGFloat = 384
}

// MARK: - Convenience Extensions
public extension CGFloat {
    // Tailwind spacing shortcuts
    static let tw_px = TailwindSpacing.px
    static let tw_0 = TailwindSpacing._0
    static let tw_1 = TailwindSpacing._1
    static let tw_2 = TailwindSpacing._2
    static let tw_3 = TailwindSpacing._3
    static let tw_4 = TailwindSpacing._4
    static let tw_5 = TailwindSpacing._5
    static let tw_6 = TailwindSpacing._6
    static let tw_8 = TailwindSpacing._8
    static let tw_10 = TailwindSpacing._10
    static let tw_12 = TailwindSpacing._12
    static let tw_16 = TailwindSpacing._16
    static let tw_20 = TailwindSpacing._20
    static let tw_24 = TailwindSpacing._24
    static let tw_32 = TailwindSpacing._32
    static let tw_40 = TailwindSpacing._40
    static let tw_48 = TailwindSpacing._48
    static let tw_56 = TailwindSpacing._56
    static let tw_64 = TailwindSpacing._64
}
