//
//  AccordionView.swift
//  Example
//
//  Created by zhangxing on 2025/9/28.
//  根据HeroUI Accordion组件创建的SwiftUI TailwindCSS版本
//

import SwiftUI

// MARK: - Accordion 枚举定义
enum TWAccordionVariant {
    case light, shadow, bordered, splitted
}

enum TWAccordionSelectionMode {
    case single, multiple
}

// MARK: - SwiftUI TailwindCSS Accordion 组件
struct TWAccordion<Content: View>: View {
    let content: Content
    var variant: TWAccordionVariant = .light
    var selectionMode: TWAccordionSelectionMode = .single
    var isCompact: Bool = false
    var showDivider: Bool = true
    var hideIndicator: Bool = false
    var disableAnimation: Bool = false
    
    init(variant: TWAccordionVariant = .light, 
         selectionMode: TWAccordionSelectionMode = .single,
         isCompact: Bool = false,
         showDivider: Bool = true,
         hideIndicator: Bool = false,
         disableAnimation: Bool = false,
         @ViewBuilder content: () -> Content) {
        self.variant = variant
        self.selectionMode = selectionMode
        self.isCompact = isCompact
        self.showDivider = showDivider
        self.hideIndicator = hideIndicator
        self.disableAnimation = disableAnimation
        self.content = content()
    }
    
    var body: some View {
        VStack(spacing: variantSpacing) {
            content
        }
        .modifier(TWAccordionVariantModifier(variant: variant))
    }
    
    private var variantSpacing: CGFloat {
        switch variant {
        case .splitted:
            return .tw_4
        default:
            return 0
        }
    }
}

struct TWAccordionVariantModifier: ViewModifier {
    let variant: TWAccordionVariant
    
    func body(content: Content) -> some View {
        switch variant {
        case .light:
            content
        case .shadow:
            content
                .bg(.white)
                .shadowMd()
                .rounded()
        case .bordered:
            content
                .bg(.white)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.gray300, lineWidth: 1)
                )
                .rounded()
        case .splitted:
            content
        }
    }
}

struct TWAccordionItem: View {
    let title: String
    let subtitle: String?
    let content: AnyView
    var startContent: AnyView?
    var indicator: AnyView?
    var isDisabled: Bool = false
    var variant: TWAccordionVariant = .light
    var isCompact: Bool = false
    var hideIndicator: Bool = false
    
    @State private var isExpanded: Bool = false
    
    init(_ title: String, 
         subtitle: String? = nil,
         startContent: AnyView? = nil,
         indicator: AnyView? = nil,
         isDisabled: Bool = false,
         variant: TWAccordionVariant = .light,
         isCompact: Bool = false,
         hideIndicator: Bool = false,
         @ViewBuilder content: () -> some View) {
        self.title = title
        self.subtitle = subtitle
        self.startContent = startContent
        self.indicator = indicator
        self.isDisabled = isDisabled
        self.variant = variant
        self.isCompact = isCompact
        self.hideIndicator = hideIndicator
        self.content = AnyView(content())
    }
    
    var body: some View {
        VStack(spacing: 0) {
            // 头部按钮
            Button(action: {
                if !isDisabled {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        isExpanded.toggle()
                    }
                }
            }) {
                HStack(spacing: .tw_3) {
                    // Start Content
                    if let startContent = startContent {
                        startContent
                    }
                    
                    // Title 和 Subtitle
                    VStack(alignment: .leading, spacing: .tw_1) {
                        Text(title)
                            .font(isCompact ? .textBase() : .textLg())
                            .fontWeight(.medium)
                            .textColor(isDisabled ? .gray400 : .gray900)
                        
                        if let subtitle = subtitle {
                            Text(subtitle)
                                .font(.textSm())
                                .textColor(.gray600)
                        }
                    }
                    
                    Spacer()
                    
                    // Indicator
                    if !hideIndicator {
                        if let customIndicator = indicator {
                            customIndicator
                        } else {
                            Image(systemName: "chevron.down")
                                .font(.textSm())
                                .textColor(isDisabled ? .gray400 : .gray600)
                                .rotationEffect(.degrees(isExpanded ? 180 : 0))
                                .animation(.easeInOut(duration: 0.2), value: isExpanded)
                        }
                    }
                }
                .p(isCompact ? .tw_3 : .tw_4)
            }
            .buttonStyle(PlainButtonStyle())
            .bg(headerBackgroundColor)
            
            // 分隔线
            if variant == .bordered || variant == .light {
                Divider()
                    .bg(.gray200)
            }
            
            // 内容区域
            if isExpanded {
                content
                    .p(isCompact ? .tw_3 : .tw_4)
                    .bg(contentBackgroundColor)
                    .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
        .modifier(TWAccordionItemVariantModifier(variant: variant))
    }
    
    private var headerBackgroundColor: Color {
        switch variant {
        case .light:
            return .gray50
        case .shadow, .bordered:
            return .white
        case .splitted:
            return .white
        }
    }
    
    private var contentBackgroundColor: Color {
        switch variant {
        case .light:
            return .white
        case .shadow, .bordered:
            return .gray50
        case .splitted:
            return .gray50
        }
    }
}

struct TWAccordionItemVariantModifier: ViewModifier {
    let variant: TWAccordionVariant
    
    func body(content: Content) -> some View {
        switch variant {
        case .light:
            content
        case .shadow:
            content
                .shadowMd()
                .rounded()
        case .bordered:
            content
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.gray300, lineWidth: 1)
                )
                .rounded()
        case .splitted:
            content
                .shadowSm()
                .rounded()
        }
    }
}

// MARK: - Accordion Examples View
struct AccordionView: View {
    @State private var selectedKeys: Set<String> = []
    
    var body: some View {
        ScrollView(.vertical) {
            VStack(spacing: .tw_8) {
                
                // MARK: - 标题
                VStack(spacing: .tw_4) {
                    Text("SwiftUI TailwindCSS Accordion")
                        .font(.text3Xl())
                        .fontWeight(.bold)
                        .textColor(.gray900)
                    
                    Text("基于HeroUI设计的手风琴组件")
                        .font(.textLg())
                        .textColor(.gray600)
                        .fontWeight(.medium)
                }
                .p(.tw_6)
                .bg(.blue50)
                .rounded()
                
                // MARK: - 基础用法
                ExampleSection(title: "基础用法") {
                    TWAccordion {
                        TWAccordionItem("What is TailwindCSS?") {
                            Text("TailwindCSS is a utility-first CSS framework that provides low-level utility classes to build custom designs without ever leaving your HTML.")
                                .font(.textBase())
                                .textColor(.gray700)
                        }
                        
                        TWAccordionItem("How to use SwiftUI TailwindCSS?") {
                            Text("Simply import our package and start using utility classes like .p(.tw_4), .bg(.blue500), .textColor(.white) to style your SwiftUI views.")
                                .font(.textBase())
                                .textColor(.gray700)
                        }
                        
                        TWAccordionItem("Why choose utility-first approach?") {
                            Text("Utility classes help you build complex components from a constrained set of primitive utilities. This leads to more consistent designs and faster development.")
                                .font(.textBase())
                                .textColor(.gray700)
                        }
                    }
                }
                
                // MARK: - 带副标题
                ExampleSection(title: "带副标题") {
                    TWAccordion {
                        TWAccordionItem("SwiftUI 基础", 
                                       subtitle: "了解SwiftUI的核心概念") {
                            VStack(alignment: .leading, spacing: .tw_3) {
                                Text("SwiftUI是苹果开发的声明式UI框架。")
                                    .font(.textBase())
                                    .textColor(.gray700)
                                
                                Text("主要特点包括：")
                                    .font(.textBase())
                                    .fontWeight(.medium)
                                    .textColor(.gray800)
                                
                                VStack(alignment: .leading, spacing: .tw_2) {
                                    BulletPoint("声明式语法")
                                    BulletPoint("数据驱动")
                                    BulletPoint("跨平台支持")
                                    BulletPoint("实时预览")
                                }
                            }
                        }
                        
                        TWAccordionItem("TailwindCSS 优势", 
                                       subtitle: "为什么选择实用优先的方法") {
                            VStack(alignment: .leading, spacing: .tw_3) {
                                Text("TailwindCSS提供了完整的设计系统。")
                                    .font(.textBase())
                                    .textColor(.gray700)
                                
                                VStack(alignment: .leading, spacing: .tw_2) {
                                    BulletPoint("快速开发")
                                    BulletPoint("一致的设计")
                                    BulletPoint("易于维护")
                                    BulletPoint("高度可定制")
                                }
                            }
                        }
                    }
                }
                
                // MARK: - Compact样式
                ExampleSection(title: "紧凑样式 (Compact)") {
                    TWAccordion {
                        TWAccordionItem("Compact Item 1", isCompact: true) {
                            Text("This is a compact accordion item with reduced padding.")
                                .font(.textSm())
                                .textColor(.gray600)
                        }
                        
                        TWAccordionItem("Compact Item 2", isCompact: true) {
                            Text("Compact style is perfect for dense layouts where space is limited.")
                                .font(.textSm())
                                .textColor(.gray600)
                        }
                    }
                }
                
                // MARK: - Light变体
                ExampleSection(title: "Light 变体") {
                    TWAccordion(variant: .light) {
                        TWAccordionItem("Light Variant", variant: .light) {
                            Text("This is the light variant with a subtle background.")
                                .font(.textBase())
                                .textColor(.gray700)
                        }
                        
                        TWAccordionItem("Another Light Item", variant: .light) {
                            Text("Light variant is the default style, perfect for most use cases.")
                                .font(.textBase())
                                .textColor(.gray700)
                        }
                    }
                }
                
                // MARK: - Shadow变体
                ExampleSection(title: "Shadow 变体") {
                    TWAccordion(variant: .shadow) {
                        TWAccordionItem("Shadow Variant", variant: .shadow) {
                            Text("This variant has a subtle shadow for elevated appearance.")
                                .font(.textBase())
                                .textColor(.gray700)
                        }
                        
                        TWAccordionItem("Elevated Content", variant: .shadow) {
                            Text("Shadow variant is great for cards and prominent content.")
                                .font(.textBase())
                                .textColor(.gray700)
                        }
                    }
                }
                
                // MARK: - Bordered变体
                ExampleSection(title: "Bordered 变体") {
                    TWAccordion(variant: .bordered) {
                        TWAccordionItem("Bordered Variant", variant: .bordered) {
                            Text("This variant has a border outline for clear definition.")
                                .font(.textBase())
                                .textColor(.gray700)
                        }
                        
                        TWAccordionItem("Outlined Content", variant: .bordered) {
                            Text("Bordered variant provides clear visual boundaries.")
                                .font(.textBase())
                                .textColor(.gray700)
                        }
                    }
                }
                
                // MARK: - Splitted变体
                ExampleSection(title: "Splitted 变体") {
                    TWAccordion(variant: .splitted) {
                        TWAccordionItem("First Split Item", variant: .splitted) {
                            Text("Splitted variant separates each item with spacing.")
                                .font(.textBase())
                                .textColor(.gray700)
                        }
                        
                        TWAccordionItem("Second Split Item", variant: .splitted) {
                            Text("Each item appears as an individual card.")
                                .font(.textBase())
                                .textColor(.gray700)
                        }
                        
                        TWAccordionItem("Third Split Item", variant: .splitted) {
                            Text("Perfect for showcasing separate sections.")
                                .font(.textBase())
                                .textColor(.gray700)
                        }
                    }
                }
                
                // MARK: - 带开始内容
                ExampleSection(title: "带开始内容 (Start Content)") {
                    TWAccordion(variant: .bordered) {
                        TWAccordionItem("用户设置", 
                                       startContent: AnyView(
                                        Image(systemName: "person.circle.fill")
                                            .font(.text2Xl())
                                            .textColor(.blue600)
                                       )) {
                            VStack(alignment: .leading, spacing: .tw_3) {
                                Text("管理你的账户设置和偏好。")
                                    .font(.textBase())
                                    .textColor(.gray700)
                                
                                VStack(alignment: .leading, spacing: .tw_2) {
                                    BulletPoint("个人信息")
                                    BulletPoint("隐私设置")
                                    BulletPoint("通知偏好")
                                }
                            }
                        }
                        
                        TWAccordionItem("安全设置", 
                                       startContent: AnyView(
                                        Image(systemName: "shield.fill")
                                            .font(.text2Xl())
                                            .textColor(.green600)
                                       )) {
                            VStack(alignment: .leading, spacing: .tw_3) {
                                Text("保护你的账户安全。")
                                    .font(.textBase())
                                    .textColor(.gray700)
                                
                                VStack(alignment: .leading, spacing: .tw_2) {
                                    BulletPoint("双重验证")
                                    BulletPoint("密码管理")
                                    BulletPoint("登录记录")
                                }
                            }
                        }
                        
                        TWAccordionItem("通知设置", 
                                       startContent: AnyView(
                                        Image(systemName: "bell.fill")
                                            .font(.text2Xl())
                                            .textColor(.orange)
                                       )) {
                            Text("自定义你的通知偏好和提醒设置。")
                                .font(.textBase())
                                .textColor(.gray700)
                        }
                    }
                }
                
                // MARK: - 自定义指示器
                ExampleSection(title: "自定义指示器") {
                    TWAccordion(variant: .shadow) {
                        TWAccordionItem("Plus/Minus指示器", 
                                       indicator: AnyView(
                                        Image(systemName: "plus.circle.fill")
                                            .font(.textLg())
                                            .textColor(.blue600)
                                       )) {
                            Text("这个项目使用了自定义的加号指示器。")
                                .font(.textBase())
                                .textColor(.gray700)
                        }
                        
                        TWAccordionItem("星形指示器", 
                                       indicator: AnyView(
                                        Image(systemName: "star.fill")
                                            .font(.textLg())
                                            .textColor(.yellow500)
                                       )) {
                            Text("你可以使用任何图标作为指示器。")
                                .font(.textBase())
                                .textColor(.gray700)
                        }
                        
                        TWAccordionItem("无指示器", hideIndicator: true) {
                            Text("这个项目隐藏了指示器。")
                                .font(.textBase())
                                .textColor(.gray700)
                        }
                    }
                }
                
                // MARK: - 禁用状态
                ExampleSection(title: "禁用状态") {
                    TWAccordion(variant: .bordered) {
                        TWAccordionItem("正常项目") {
                            Text("这是一个正常的可点击项目。")
                                .font(.textBase())
                                .textColor(.gray700)
                        }
                        
                        TWAccordionItem("禁用项目", isDisabled: true) {
                            Text("这个项目被禁用了，无法点击。")
                                .font(.textBase())
                                .textColor(.gray500)
                        }
                        
                        TWAccordionItem("另一个正常项目") {
                            Text("这也是一个正常的可点击项目。")
                                .font(.textBase())
                                .textColor(.gray700)
                        }
                    }
                }
                
                // MARK: - TailwindCSS语法演示
                ExampleSection(title: "TailwindCSS 语法演示") {
                    VStack(alignment: .leading, spacing: .tw_4) {
                        VStack(alignment: .leading, spacing: .tw_4) {
                            Text("SwiftUI TailwindCSS Accordion 语法")
                                .font(.textXl())
                                .fontWeight(.semibold)
                                .textColor(.gray900)
                            
                            VStack(alignment: .leading, spacing: .tw_3) {
                                AccordionCodeBlock(
                                    title: "基础用法:",
                                    code: """
                                    TWAccordion {
                                        TWAccordionItem("标题") {
                                            Text("内容")
                                                .font(.textBase())
                                                .textColor(.gray700)
                                        }
                                    }
                                    """
                                )
                                
                                AccordionCodeBlock(
                                    title: "变体样式:",
                                    code: """
                                    TWAccordion(variant: .shadow) {
                                        TWAccordionItem("标题", variant: .shadow) {
                                            // 内容
                                        }
                                    }
                                    """
                                )
                                
                                AccordionCodeBlock(
                                    title: "带图标和副标题:",
                                    code: """
                                    TWAccordionItem("设置",
                                                   subtitle: "管理偏好",
                                                   startContent: AnyView(
                                                       Image(systemName: "gear")
                                                           .textColor(.blue600)
                                                   )) {
                                        // 内容
                                    }
                                    """
                                )
                            }
                        }
                    }
                    .p(.tw_6)
                    .bg(.white)
                    .rounded()
                    .shadowSm()
                }
                
            }
            .p(.tw_4)
        }
        .bg(.gray50)
    }
}

// MARK: - 辅助组件

struct ExampleSection<Content: View>: View {
    let title: String
    let content: Content
    
    init(title: String, @ViewBuilder content: () -> Content) {
        self.title = title
        self.content = content()
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: .tw_4) {
            Text(title)
                .font(.textXl())
                .fontWeight(.semibold)
                .textColor(.gray900)
            
            content
        }
        .p(.tw_6)
        .bg(.white)
        .rounded()
        .shadowSm()
    }
}

struct BulletPoint: View {
    let text: String
    
    init(_ text: String) {
        self.text = text
    }
    
    var body: some View {
        HStack(spacing: .tw_2) {
            Circle()
                .fill(Color.blue600)
                .frame(width: 4, height: 4)
                .padding(.top, 6)
            
            Text(text)
                .font(.textSm())
                .textColor(.gray600)
            
            Spacer()
        }
    }
}

struct AccordionCodeBlock: View {
    let title: String
    let code: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: .tw_2) {
            Text(title)
                .font(.textBase())
                .fontWeight(.medium)
                .textColor(.gray800)
            
            Text(code)
                .font(.system(size: 12, design: .monospaced))
                .textColor(.gray600)
                .p(.tw_3)
                .bg(.gray100)
                .rounded(4)
        }
    }
}


#Preview {
    AccordionView()
}
