import SwiftUI
#if canImport(UIKit)
import UIKit
#endif

// MARK: - Tailwind-style View Modifiers
public extension View {
    
    // MARK: - Padding Modifiers (p-*, px-*, py-*, pt-*, pr-*, pb-*, pl-*)
    func p(_ value: CGFloat) -> some View {
        self.padding(value)
    }
    
    func px(_ value: CGFloat) -> some View {
        self.padding(.horizontal, value)
    }
    
    func py(_ value: CGFloat) -> some View {
        self.padding(.vertical, value)
    }
    
    func pt(_ value: CGFloat) -> some View {
        self.padding(.top, value)
    }
    
    func pr(_ value: CGFloat) -> some View {
        self.padding(.trailing, value)
    }
    
    func pb(_ value: CGFloat) -> some View {
        self.padding(.bottom, value)
    }
    
    func pl(_ value: CGFloat) -> some View {
        self.padding(.leading, value)
    }
    
    // MARK: - Margin Modifiers (m-*, mx-*, my-*, mt-*, mr-*, mb-*, ml-*)
    func m(_ value: CGFloat) -> some View {
        self.padding(value) // SwiftUI doesn't have margin, using padding as alternative
    }
    
    func mx(_ value: CGFloat) -> some View {
        self.padding(.horizontal, value)
    }
    
    func my(_ value: CGFloat) -> some View {
        self.padding(.vertical, value)
    }
    
    func mt(_ value: CGFloat) -> some View {
        self.padding(.top, value)
    }
    
    func mr(_ value: CGFloat) -> some View {
        self.padding(.trailing, value)
    }
    
    func mb(_ value: CGFloat) -> some View {
        self.padding(.bottom, value)
    }
    
    func ml(_ value: CGFloat) -> some View {
        self.padding(.leading, value)
    }
    
    // MARK: - Background Color (bg-*)
    func bg(_ color: Color) -> some View {
        self.background(color)
    }
    
    // MARK: - Text Color (text-*)
    func textColor(_ color: Color) -> some View {
        self.foregroundColor(color)
    }
    
    // MARK: - Border Radius (rounded-*)
    func rounded(_ radius: CGFloat = 8) -> some View {
        self.clipShape(RoundedRectangle(cornerRadius: radius))
    }
    
    func roundedSm() -> some View {
        self.rounded(4)
    }
    
    func roundedMd() -> some View {
        self.rounded(6)
    }
    
    func roundedLg() -> some View {
        self.rounded(8)
    }
    
    func roundedXl() -> some View {
        self.rounded(12)
    }
    
    func rounded2Xl() -> some View {
        self.rounded(16)
    }
    
    func rounded3Xl() -> some View {
        self.rounded(24)
    }
    
    func roundedFull() -> some View {
        self.clipShape(Circle())
    }
    
    // MARK: - Border (border-*)
    func border(_ color: Color, width: CGFloat = 1) -> some View {
        self.overlay(
            RoundedRectangle(cornerRadius: 0)
                .stroke(color, lineWidth: width)
        )
    }
    
    func borderT(_ color: Color, width: CGFloat = 1) -> some View {
        self.overlay(
            Rectangle()
                .frame(height: width)
                .foregroundColor(color),
            alignment: .top
        )
    }
    
    func borderB(_ color: Color, width: CGFloat = 1) -> some View {
        self.overlay(
            Rectangle()
                .frame(height: width)
                .foregroundColor(color),
            alignment: .bottom
        )
    }
    
    func borderL(_ color: Color, width: CGFloat = 1) -> some View {
        self.overlay(
            Rectangle()
                .frame(width: width)
                .foregroundColor(color),
            alignment: .leading
        )
    }
    
    func borderR(_ color: Color, width: CGFloat = 1) -> some View {
        self.overlay(
            Rectangle()
                .frame(width: width)
                .foregroundColor(color),
            alignment: .trailing
        )
    }
    
    // MARK: - Shadow (shadow-*)
    func shadowSm() -> some View {
        self.shadow(color: .black.opacity(0.05), radius: 1, x: 0, y: 1)
    }
    
    func shadowMd() -> some View {
        self.shadow(color: .black.opacity(0.1), radius: 3, x: 0, y: 1)
            .shadow(color: .black.opacity(0.06), radius: 2, x: 0, y: 1)
    }
    
    func shadowLg() -> some View {
        self.shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 4)
            .shadow(color: .black.opacity(0.06), radius: 3, x: 0, y: 2)
    }
    
    func shadowXl() -> some View {
        self.shadow(color: .black.opacity(0.1), radius: 13, x: 0, y: 5)
            .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 2)
    }
    
    func shadow2Xl() -> some View {
        self.shadow(color: .black.opacity(0.25), radius: 25, x: 0, y: 25)
    }
    
    // MARK: - Width & Height (w-*, h-*)
    func w(_ width: CGFloat) -> some View {
        self.frame(width: width)
    }
    
    func h(_ height: CGFloat) -> some View {
        self.frame(height: height)
    }
    
    func wFull() -> some View {
        self.frame(maxWidth: .infinity)
    }
    
    func hFull() -> some View {
        self.frame(maxHeight: .infinity)
    }
    
    func wScreen() -> some View {
        #if canImport(UIKit)
        self.frame(width: UIScreen.main.bounds.width)
        #else
        self.frame(maxWidth: .infinity)
        #endif
    }
    
    func hScreen() -> some View {
        #if canImport(UIKit)
        self.frame(height: UIScreen.main.bounds.height)
        #else
        self.frame(maxHeight: .infinity)
        #endif
    }
    
    // MARK: - Flex & Alignment
    func flex() -> some View {
        HStack {
            self
        }
    }
    
    func flexCol() -> some View {
        VStack {
            self
        }
    }
    
    func justifyCenter() -> some View {
        HStack {
            Spacer()
            self
            Spacer()
        }
    }
    
    func itemsCenter() -> some View {
        self.frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
    }
    
    // MARK: - Opacity (custom name to avoid conflict)
    func tw_opacity(_ value: Double) -> some View {
        self.opacity(value)
    }
}
