//
//  TailwindExtensions.swift
//  Example
//
//  Created by zhangxing on 2025/9/28.
//  TailwindCSS 原子化修饰符扩展
//

import SwiftUI

// MARK: - TailwindCSS 间距系统
extension CGFloat {
    static let tw_0 = CGFloat(0)
    static let tw_0_5 = CGFloat(2)
    static let tw_1 = CGFloat(4)
    static let tw_1_5 = CGFloat(6)
    static let tw_2 = CGFloat(8)
    static let tw_2_5 = CGFloat(10)
    static let tw_3 = CGFloat(12)
    static let tw_3_5 = CGFloat(14)
    static let tw_4 = CGFloat(16)
    static let tw_5 = CGFloat(20)
    static let tw_6 = CGFloat(24)
    static let tw_7 = CGFloat(28)
    static let tw_8 = CGFloat(32)
    static let tw_9 = CGFloat(36)
    static let tw_10 = CGFloat(40)
    static let tw_11 = CGFloat(44)
    static let tw_12 = CGFloat(48)
    static let tw_14 = CGFloat(56)
    static let tw_16 = CGFloat(64)
    static let tw_20 = CGFloat(80)
    static let tw_24 = CGFloat(96)
    static let tw_28 = CGFloat(112)
    static let tw_32 = CGFloat(128)
    
    // 圆角
    static let tw_full = CGFloat(9999)
}

// MARK: - TailwindCSS 颜色系统
extension Color {
    // Gray colors
    static let gray50 = Color(red: 0.98, green: 0.98, blue: 0.98)
    static let gray100 = Color(red: 0.96, green: 0.96, blue: 0.97)
    static let gray200 = Color(red: 0.90, green: 0.91, blue: 0.92)
    static let gray300 = Color(red: 0.83, green: 0.84, blue: 0.86)
    static let gray400 = Color(red: 0.63, green: 0.65, blue: 0.68)
    static let gray500 = Color(red: 0.42, green: 0.45, blue: 0.49)
    static let gray600 = Color(red: 0.29, green: 0.33, blue: 0.38)
    static let gray700 = Color(red: 0.21, green: 0.25, blue: 0.29)
    static let gray800 = Color(red: 0.12, green: 0.16, blue: 0.20)
    static let gray900 = Color(red: 0.07, green: 0.09, blue: 0.11)
    
    // Blue colors
    static let blue50 = Color(red: 0.94, green: 0.97, blue: 1.00)
    static let blue100 = Color(red: 0.86, green: 0.93, blue: 1.00)
    static let blue200 = Color(red: 0.75, green: 0.85, blue: 0.99)
    static let blue300 = Color(red: 0.58, green: 0.74, blue: 0.98)
    static let blue400 = Color(red: 0.38, green: 0.61, blue: 0.93)
    static let blue500 = Color(red: 0.23, green: 0.52, blue: 0.88)
    static let blue600 = Color(red: 0.15, green: 0.46, blue: 0.82)
    static let blue700 = Color(red: 0.12, green: 0.39, blue: 0.71)
    static let blue800 = Color(red: 0.12, green: 0.31, blue: 0.57)
    static let blue900 = Color(red: 0.12, green: 0.24, blue: 0.44)
    
    // Green colors
    static let green50 = Color(red: 0.94, green: 0.99, blue: 0.95)
    static let green100 = Color(red: 0.86, green: 0.98, blue: 0.89)
    static let green500 = Color(red: 0.13, green: 0.80, blue: 0.33)
    static let green600 = Color(red: 0.09, green: 0.66, blue: 0.23)
    static let green800 = Color(red: 0.05, green: 0.46, blue: 0.13)
    
    // Red colors
    static let red50 = Color(red: 1.00, green: 0.95, blue: 0.95)
    static let red100 = Color(red: 1.00, green: 0.89, blue: 0.89)
    static let red500 = Color(red: 0.94, green: 0.27, blue: 0.27)
    static let red600 = Color(red: 0.86, green: 0.15, blue: 0.15)
    
    // Orange colors
    static let orange = Color.orange
    
    // Yellow colors
    static let yellow500 = Color(red: 0.92, green: 0.67, blue: 0.05)
    
    // Purple colors
    static let purple600 = Color(red: 0.58, green: 0.15, blue: 0.86)
}

// MARK: - TailwindCSS 字体系统
extension Font {
    static func textXs() -> Font { .system(size: 12) }
    static func textSm() -> Font { .system(size: 14) }
    static func textBase() -> Font { .system(size: 16) }
    static func textLg() -> Font { .system(size: 18) }
    static func textXl() -> Font { .system(size: 20) }
    static func text2Xl() -> Font { .system(size: 24) }
    static func text3Xl() -> Font { .system(size: 30) }
    static func text4Xl() -> Font { .system(size: 36) }
    static func text5Xl() -> Font { .system(size: 48) }
    static func text6Xl() -> Font { .system(size: 60) }
}

    // MARK: - TailwindCSS 原子化修饰符
extension View {
    // MARK: - Padding (内边距)
    func p(_ value: CGFloat) -> some View {
        return self.padding(value)
    }
    
    func px(_ value: CGFloat) -> some View {
        return self.padding(.horizontal, value)
    }
    
    func py(_ value: CGFloat) -> some View {
        return self.padding(.vertical, value)
    }
    
    func pt(_ value: CGFloat) -> some View {
        return self.padding(.top, value)
    }
    
    func pb(_ value: CGFloat) -> some View {
        return self.padding(.bottom, value)
    }
    
    func pl(_ value: CGFloat) -> some View {
        return self.padding(.leading, value)
    }
    
    func pr(_ value: CGFloat) -> some View {
        return self.padding(.trailing, value)
    }
    
    // MARK: - Margin (外边距) - 使用offset模拟
    func m(_ value: CGFloat) -> some View {
        return self.padding(value)
    }
    
    func mx(_ value: CGFloat) -> some View {
        return self.padding(.horizontal, value)
    }
    
    func my(_ value: CGFloat) -> some View {
        return self.padding(.vertical, value)
    }
    
    func mt(_ value: CGFloat) -> some View {
        return self.padding(.top, value)
    }
    
    func mb(_ value: CGFloat) -> some View {
        return self.padding(.bottom, value)
    }
    
    func ml(_ value: CGFloat) -> some View {
        return self.padding(.leading, value)
    }
    
    func mr(_ value: CGFloat) -> some View {
        return self.padding(.trailing, value)
    }
    
    // MARK: - Background (背景)
    func bg(_ color: Color) -> some View {
        return self.background(color)
    }
    
    // MARK: - Text Color (文字颜色)
    func textColor(_ color: Color) -> some View {
        return self.foregroundColor(color)
    }
    
    // MARK: - Font Weight (字体粗细) - 使用原生SwiftUI方法
    // 注意：SwiftUI已有.fontWeight()方法，直接使用即可
    
    // MARK: - Rounded Corners (圆角)
    func rounded(_ radius: CGFloat = 8) -> some View {
        return self.clipShape(RoundedRectangle(cornerRadius: radius))
    }
    
    func roundedFull() -> some View {
        return self.clipShape(Circle())
    }
    
    func roundedNone() -> some View {
        return self.rounded(0)
    }
    
    func roundedSm() -> some View {
        return self.rounded(2)
    }
    
    func roundedMd() -> some View {
        return self.rounded(6)
    }
    
    func roundedLg() -> some View {
        return self.rounded(8)
    }
    
    func roundedXl() -> some View {
        return self.rounded(12)
    }
    
    func rounded2Xl() -> some View {
        return self.rounded(16)
    }
    
    func rounded3Xl() -> some View {
        return self.rounded(24)
    }
    
    // MARK: - Border (边框)
    func border(_ color: Color, width: CGFloat = 1) -> some View {
        return self.overlay(
            RoundedRectangle(cornerRadius: 0)
                .stroke(color, lineWidth: width)
        )
    }
    
    func borderRounded(_ color: Color, width: CGFloat = 1, radius: CGFloat = 8) -> some View {
        return self.overlay(
            RoundedRectangle(cornerRadius: radius)
                .stroke(color, lineWidth: width)
        )
    }
    
    // MARK: - Shadows (阴影)
    func shadowSm() -> some View {
        return self.shadow(color: .black.opacity(0.05), radius: 1, x: 0, y: 1)
    }
    
    func shadowMd() -> some View {
        return self.shadow(color: .black.opacity(0.1), radius: 3, x: 0, y: 1)
            .shadow(color: .black.opacity(0.06), radius: 2, x: 0, y: 1)
    }
    
    func shadowLg() -> some View {
        return self.shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 4)
            .shadow(color: .black.opacity(0.06), radius: 3, x: 0, y: 2)
    }
    
    func shadowXl() -> some View {
        return self.shadow(color: .black.opacity(0.1), radius: 15, x: 0, y: 10)
            .shadow(color: .black.opacity(0.04), radius: 6, x: 0, y: 4)
    }
    
    func shadow2Xl() -> some View {
        return self.shadow(color: .black.opacity(0.25), radius: 25, x: 0, y: 25)
    }
    
    func shadowNone() -> some View {
        return self.shadow(radius: 0)
    }
    
    // MARK: - Width & Height (宽高)
    func wFull() -> some View {
        return self.frame(maxWidth: .infinity)
    }
    
    func hFull() -> some View {
        return self.frame(maxHeight: .infinity)
    }
    
    func w(_ value: CGFloat) -> some View {
        return self.frame(width: value)
    }
    
    func h(_ value: CGFloat) -> some View {
        return self.frame(height: value)
    }
    
    func size(_ value: CGFloat) -> some View {
        return self.frame(width: value, height: value)
    }
    
    func wScreen() -> some View {
        return self.frame(maxWidth: .infinity)
    }
    
    func hScreen() -> some View {
        return self.frame(maxHeight: .infinity)
    }
    
    // MARK: - Text Alignment (文字对齐)
    func textLeft() -> some View {
        return self.multilineTextAlignment(.leading)
    }
    
    func textCenter() -> some View {
        return self.multilineTextAlignment(.center)
    }
    
    func textRight() -> some View {
        return self.multilineTextAlignment(.trailing)
    }
    
    // MARK: - Opacity (透明度)
    func tw_opacity(_ value: Double) -> some View {
        return self.opacity(value)
    }
    
    // MARK: - Transform (变换)
    func scale(_ value: CGFloat) -> some View {
        return self.scaleEffect(value)
    }
    
    func rotate(_ degrees: Double) -> some View {
        return self.rotationEffect(.degrees(degrees))
    }
    
    // MARK: - Display (显示控制)
    func hidden(_ isHidden: Bool = true) -> some View {
        return self.opacity(isHidden ? 0 : 1)
    }
    
    // MARK: - Flex & Layout (布局)
    func flex() -> some View {
        return self.frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    
    func flexRow() -> some View {
        return self.frame(maxWidth: .infinity)
    }
    
    func flexCol() -> some View {
        return self.frame(maxHeight: .infinity)
    }
    
    func justifyCenter() -> some View {
        return self.frame(maxWidth: .infinity)
    }
    
    func itemsCenter() -> some View {
        return self.frame(maxHeight: .infinity)
    }
    
    func selfCenter() -> some View {
        return self.frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}