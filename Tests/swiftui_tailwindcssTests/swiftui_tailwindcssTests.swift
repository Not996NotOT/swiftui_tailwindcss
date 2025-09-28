import XCTest
@testable import swiftui_tailwindcss
import SwiftUI

final class swiftui_tailwindcssTests: XCTestCase {
    
    func testTailwindSpacingValues() throws {
        // 测试间距值是否正确
        XCTAssertEqual(TailwindSpacing._1, 4)
        XCTAssertEqual(TailwindSpacing._2, 8)
        XCTAssertEqual(TailwindSpacing._4, 16)
        XCTAssertEqual(TailwindSpacing._8, 32)
        XCTAssertEqual(TailwindSpacing._16, 64)
    }
    
    func testTailwindFontSizes() throws {
        // 测试字体大小值是否正确
        XCTAssertEqual(TailwindFont.xs, 12)
        XCTAssertEqual(TailwindFont.sm, 14)
        XCTAssertEqual(TailwindFont.base, 16)
        XCTAssertEqual(TailwindFont.lg, 18)
        XCTAssertEqual(TailwindFont.xl, 20)
        XCTAssertEqual(TailwindFont.xl2, 24)
    }
    
    func testCGFloatExtensions() throws {
        // 测试 CGFloat 扩展
        XCTAssertEqual(CGFloat.tw_1, 4)
        XCTAssertEqual(CGFloat.tw_2, 8)
        XCTAssertEqual(CGFloat.tw_4, 16)
        XCTAssertEqual(CGFloat.tw_8, 32)
    }
    
    func testSwiftUITailwindVersion() throws {
        // 测试版本信息
        XCTAssertEqual(SwiftUITailwind.version, "1.0.0")
    }
    
    func testButtonStyles() throws {
        // 测试按钮样式枚举
        let primaryButton = TWButton.ButtonStyle.primary
        let secondaryButton = TWButton.ButtonStyle.secondary
        let outlineButton = TWButton.ButtonStyle.outline
        
        XCTAssertNotNil(primaryButton)
        XCTAssertNotNil(secondaryButton)
        XCTAssertNotNil(outlineButton)
    }
    
    func testButtonSizes() throws {
        // 测试按钮尺寸枚举
        let smallSize = TWButton.ButtonSize.small
        let mediumSize = TWButton.ButtonSize.medium
        let largeSize = TWButton.ButtonSize.large
        
        XCTAssertNotNil(smallSize)
        XCTAssertNotNil(mediumSize)
        XCTAssertNotNil(largeSize)
    }
}