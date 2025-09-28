//
//  DemoDetailView.swift
//  Example
//
//  Created by zhangxing on 2025/9/28.
//  Demo详情页面，展示组件的三行对比格式
//

import SwiftUI

struct DemoDetailView: View {
    let example: DemoExample
    
    var body: some View {
        ScrollView(.vertical) {
            LazyVStack(spacing: .tw_8) {
                // 标题区域
                VStack(alignment: .leading, spacing: .tw_4) {
                    HStack(spacing: .tw_4) {
                        VStack(alignment: .leading, spacing: .tw_2) {
                            Text(example.rawValue)
                                .font(.text3Xl())
                                .fontWeight(.bold)
                                .textColor(.gray900)
                            
                            Text(example.description)
                                .font(.textLg())
                                .textColor(.gray600)
                        }
                        
                        Spacer()
                        
                        // 代码对比标签
                        ComparisonIndicator()
                    }
                }
                .p(.tw_6)
                .bg(.blue50)
                .rounded()
                
                // 根据不同示例显示对应的组件
                demoSection(for: example)
            }
            .p(.tw_4)
        }
        .bg(.gray50)
        .navigationBarTitleDisplayMode(.inline)
    }
    
    @ViewBuilder
    private func demoSection(for example: DemoExample) -> some View {
        switch example {
        case .buttonDemo:
            ButtonDemoSection()
        case .cardDemo:
            CardDemoSection()
        case .inputDemo:
            InputDemoSection()
        case .badgeDemo:
            BadgeDemoSection()
        case .accordionDemo:
            AccordionDemoSection()
        case .flexDemo:
            FlexDemoSection()
        case .gridDemo:
            GridDemoSection()
        case .spacingDemo:
            SpacingDemoSection()
        case .formDemo:
            FormDemoSection()
        case .tabDemo:
            TabDemoSection()
        case .breadcrumbDemo:
            BreadcrumbDemoSection()
        case .alertDemo:
            AlertDemoSection()
        case .toastDemo:
            ToastDemoSection()
        }
    }
}

// MARK: - 按钮组件演示区域
struct ButtonDemoSection: View {
    var body: some View {
        VStack(spacing: .tw_6) {
            
            // 按钮样式演示
            ComponentDemo(
                title: "按钮样式",
                description: "不同样式的按钮组件",
                effect: {
                    HStack(spacing: .tw_3) {
                        Button("Primary") { }
                            .px(.tw_6)
                            .py(.tw_3)
                            .bg(.blue600)
                            .textColor(.white)
                            .font(.textBase())
                            .fontWeight(.medium)
                            .rounded(.tw_2)
                        
                        Button("Secondary") { }
                            .px(.tw_6)
                            .py(.tw_3)
                            .bg(.gray600)
                            .textColor(.white)
                            .font(.textBase())
                            .fontWeight(.medium)
                            .rounded(.tw_2)
                        
                        Button("Outline") { }
                            .px(.tw_6)
                            .py(.tw_3)
                            .bg(.clear)
                            .textColor(.blue600)
                            .font(.textBase())
                            .fontWeight(.medium)
                            .rounded(.tw_2)
                            .overlay(
                                RoundedRectangle(cornerRadius: .tw_2)
                                    .stroke(Color.blue600, lineWidth: 1)
                            )
                        
                        Button("Danger") { }
                            .px(.tw_6)
                            .py(.tw_3)
                            .bg(.red600)
                            .textColor(.white)
                            .font(.textBase())
                            .fontWeight(.medium)
                            .rounded(.tw_2)
                    }
                },
                originalCode: """
                HStack(spacing: 12) {
                    Button("Primary") { }
                        .padding(.horizontal, 24)
                        .padding(.vertical, 12)
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .font(.system(size: 16, weight: .medium))
                        .cornerRadius(8)
                    
                    Button("Secondary") { }
                        .padding(.horizontal, 24)
                        .padding(.vertical, 12)
                        .background(Color.gray)
                        .foregroundColor(.white)
                        .font(.system(size: 16, weight: .medium))
                        .cornerRadius(8)
                    
                    Button("Outline") { }
                        .padding(.horizontal, 24)
                        .padding(.vertical, 12)
                        .background(Color.clear)
                        .foregroundColor(.blue)
                        .font(.system(size: 16, weight: .medium))
                        .cornerRadius(8)
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(Color.blue, lineWidth: 1)
                        )
                    
                    Button("Danger") { }
                        .padding(.horizontal, 24)
                        .padding(.vertical, 12)
                        .background(Color.red)
                        .foregroundColor(.white)
                        .font(.system(size: 16, weight: .medium))
                        .cornerRadius(8)
                }
                """,
                tailwindCode: """
                HStack(spacing: .tw_3) {
                    Button("Primary") { }
                        .px(.tw_6).py(.tw_3)
                        .bg(.blue600).textColor(.white)
                        .font(.textBase()).fontWeight(.medium)
                        .rounded(.tw_2)
                    
                    Button("Secondary") { }
                        .px(.tw_6).py(.tw_3)
                        .bg(.gray600).textColor(.white)
                        .font(.textBase()).fontWeight(.medium)
                        .rounded(.tw_2)
                    
                    Button("Outline") { }
                        .px(.tw_6).py(.tw_3)
                        .bg(.clear).textColor(.blue600)
                        .font(.textBase()).fontWeight(.medium)
                        .rounded(.tw_2)
                        .overlay(
                            RoundedRectangle(cornerRadius: .tw_2)
                                .stroke(Color.blue600, lineWidth: 1)
                        )
                    
                    Button("Danger") { }
                        .px(.tw_6).py(.tw_3)
                        .bg(.red600).textColor(.white)
                        .font(.textBase()).fontWeight(.medium)
                        .rounded(.tw_2)
                }
                """
            )
            
            // 按钮尺寸演示
            ComponentDemo(
                title: "按钮尺寸",
                description: "不同尺寸的按钮",
                effect: {
                    VStack(spacing: .tw_3) {
                        Button("Small Button") { }
                            .px(.tw_4)
                            .py(.tw_2)
                            .bg(.blue600)
                            .textColor(.white)
                            .font(.textSm())
                            .fontWeight(.medium)
                            .rounded(.tw_2)
                        
                        Button("Medium Button") { }
                            .px(.tw_6)
                            .py(.tw_3)
                            .bg(.blue600)
                            .textColor(.white)
                            .font(.textBase())
                            .fontWeight(.medium)
                            .rounded(.tw_2)
                        
                        Button("Large Button") { }
                            .px(.tw_8)
                            .py(.tw_4)
                            .bg(.blue600)
                            .textColor(.white)
                            .font(.textLg())
                            .fontWeight(.medium)
                            .rounded(.tw_2)
                    }
                },
                originalCode: """
                VStack(spacing: 12) {
                    Button("Small Button") { }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .font(.system(size: 14, weight: .medium))
                        .cornerRadius(8)
                    
                    Button("Medium Button") { }
                        .padding(.horizontal, 24)
                        .padding(.vertical, 12)
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .font(.system(size: 16, weight: .medium))
                        .cornerRadius(8)
                    
                    Button("Large Button") { }
                        .padding(.horizontal, 32)
                        .padding(.vertical, 16)
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .font(.system(size: 18, weight: .medium))
                        .cornerRadius(8)
                }
                """,
                tailwindCode: """
                VStack(spacing: .tw_3) {
                    Button("Small Button") { }
                        .px(.tw_4).py(.tw_2)
                        .bg(.blue600).textColor(.white)
                        .font(.textSm()).fontWeight(.medium)
                        .rounded(.tw_2)
                    
                    Button("Medium Button") { }
                        .px(.tw_6).py(.tw_3)
                        .bg(.blue600).textColor(.white)
                        .font(.textBase()).fontWeight(.medium)
                        .rounded(.tw_2)
                    
                    Button("Large Button") { }
                        .px(.tw_8).py(.tw_4)
                        .bg(.blue600).textColor(.white)
                        .font(.textLg()).fontWeight(.medium)
                        .rounded(.tw_2)
                }
                """
            )
            
            // 全宽按钮演示
            ComponentDemo(
                title: "全宽按钮",
                description: "占满容器宽度的按钮",
                effect: {
                    Button("Full Width Button") { }
                        .wFull()
                        .py(.tw_4)
                        .bg(.blue600)
                        .textColor(.white)
                        .font(.textLg())
                        .fontWeight(.medium)
                        .rounded(.tw_2)
                },
                originalCode: """
                Button("Full Width Button") { }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16)
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .font(.system(size: 18, weight: .medium))
                    .cornerRadius(8)
                """,
                tailwindCode: """
                Button("Full Width Button") { }
                    .wFull()
                    .py(.tw_4)
                    .bg(.blue600)
                    .textColor(.white)
                    .font(.textLg())
                    .fontWeight(.medium)
                    .rounded(.tw_2)
                """
            )
        }
    }
}

// MARK: - 卡片组件演示区域
struct CardDemoSection: View {
    var body: some View {
        VStack(spacing: .tw_6) {
            ComponentDemo(
                title: "基础卡片",
                description: "带阴影和圆角的基础卡片",
                effect: {
                    VStack(alignment: .leading, spacing: .tw_4) {
                        Text("卡片标题")
                            .font(.textXl())
                            .fontWeight(.semibold)
                            .textColor(.gray900)
                        
                        Text("这是卡片的内容描述，展示了如何使用TailwindCSS原子化修饰符来创建美观的卡片组件。")
                            .font(.textBase())
                            .textColor(.gray600)
                        
                        HStack {
                            Button("主要操作") { }
                                .px(.tw_4)
                                .py(.tw_2)
                                .bg(.blue600)
                                .textColor(.white)
                                .font(.textSm())
                                .fontWeight(.medium)
                                .rounded(.tw_2)
                            
                            Button("次要操作") { }
                                .px(.tw_4)
                                .py(.tw_2)
                                .bg(.clear)
                                .textColor(.gray600)
                                .font(.textSm())
                                .fontWeight(.medium)
                                .rounded(.tw_2)
                                .overlay(
                                    RoundedRectangle(cornerRadius: .tw_2)
                                        .stroke(Color.gray300, lineWidth: 1)
                                )
                            
                            Spacer()
                        }
                    }
                    .p(.tw_6)
                    .bg(.white)
                    .rounded(.tw_3)
                    .shadowMd()
                },
                originalCode: """
                VStack(alignment: .leading, spacing: 16) {
                    Text("卡片标题")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundColor(.primary)
                    
                    Text("这是卡片的内容描述...")
                        .font(.system(size: 16))
                        .foregroundColor(.secondary)
                    
                    HStack {
                        Button("主要操作") { }
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .font(.system(size: 14, weight: .medium))
                            .cornerRadius(8)
                        
                        Button("次要操作") { }
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                            .background(Color.clear)
                            .foregroundColor(.secondary)
                            .font(.system(size: 14, weight: .medium))
                            .cornerRadius(8)
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(Color.gray, lineWidth: 1)
                            )
                        Spacer()
                    }
                }
                .padding(24)
                .background(Color.white)
                .cornerRadius(12)
                .shadow(radius: 8)
                """,
                tailwindCode: """
                VStack(alignment: .leading, spacing: .tw_4) {
                    Text("卡片标题")
                        .font(.textXl())
                        .fontWeight(.semibold)
                        .textColor(.gray900)
                    
                    Text("这是卡片的内容描述...")
                        .font(.textBase())
                        .textColor(.gray600)
                    
                    HStack {
                        Button("主要操作") { }
                            .px(.tw_4).py(.tw_2)
                            .bg(.blue600).textColor(.white)
                            .font(.textSm()).fontWeight(.medium)
                            .rounded(.tw_2)
                        
                        Button("次要操作") { }
                            .px(.tw_4).py(.tw_2)
                            .bg(.clear).textColor(.gray600)
                            .font(.textSm()).fontWeight(.medium)
                            .rounded(.tw_2)
                            .overlay(
                                RoundedRectangle(cornerRadius: .tw_2)
                                    .stroke(Color.gray300, lineWidth: 1)
                            )
                        Spacer()
                    }
                }
                .p(.tw_6)
                .bg(.white)
                .rounded(.tw_3)
                .shadowMd()
                """
            )
        }
    }
}

// MARK: - 输入框组件演示区域  
struct InputDemoSection: View {
    @State private var text1 = ""
    @State private var text2 = ""
    @State private var text3 = ""
    
    var body: some View {
        VStack(spacing: .tw_6) {
            ComponentDemo(
                title: "基础输入框",
                description: "带边框和焦点状态的输入框",
                effect: {
                    VStack(spacing: .tw_4) {
                        TextField("请输入用户名", text: $text1)
                            .px(.tw_4)
                            .py(.tw_3)
                            .bg(.white)
                            .overlay(
                                RoundedRectangle(cornerRadius: .tw_2)
                                    .stroke(Color.gray300, lineWidth: 1)
                            )
                            .font(.textBase())
                            .textColor(.gray900)
                        
                        TextField("请输入邮箱地址", text: $text2)
                            .px(.tw_4)
                            .py(.tw_3)
                            .bg(.white)
                            .overlay(
                                RoundedRectangle(cornerRadius: .tw_2)
                                    .stroke(Color.blue500, lineWidth: 2)
                            )
                            .font(.textBase())
                            .textColor(.gray900)
                        
                        SecureField("请输入密码", text: $text3)
                            .px(.tw_4)
                            .py(.tw_3)
                            .bg(.white)
                            .overlay(
                                RoundedRectangle(cornerRadius: .tw_2)
                                    .stroke(Color.gray300, lineWidth: 1)
                            )
                            .font(.textBase())
                            .textColor(.gray900)
                    }
                },
                originalCode: """
                VStack(spacing: 16) {
                    TextField("请输入用户名", text: $text1)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 12)
                        .background(Color.white)
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(Color.gray, lineWidth: 1)
                        )
                        .font(.system(size: 16))
                        .foregroundColor(.primary)
                    
                    TextField("请输入邮箱地址", text: $text2)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 12)
                        .background(Color.white)
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(Color.blue, lineWidth: 2)
                        )
                        .font(.system(size: 16))
                        .foregroundColor(.primary)
                    
                    SecureField("请输入密码", text: $text3)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 12)
                        .background(Color.white)
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(Color.gray, lineWidth: 1)
                        )
                        .font(.system(size: 16))
                        .foregroundColor(.primary)
                }
                """,
                tailwindCode: """
                VStack(spacing: .tw_4) {
                    TextField("请输入用户名", text: $text1)
                        .px(.tw_4).py(.tw_3)
                        .bg(.white)
                        .overlay(
                            RoundedRectangle(cornerRadius: .tw_2)
                                .stroke(Color.gray300, lineWidth: 1)
                        )
                        .font(.textBase()).textColor(.gray900)
                    
                    TextField("请输入邮箱地址", text: $text2)
                        .px(.tw_4).py(.tw_3)
                        .bg(.white)
                        .overlay(
                            RoundedRectangle(cornerRadius: .tw_2)
                                .stroke(Color.blue500, lineWidth: 2)
                        )
                        .font(.textBase()).textColor(.gray900)
                    
                    SecureField("请输入密码", text: $text3)
                        .px(.tw_4).py(.tw_3)
                        .bg(.white)
                        .overlay(
                            RoundedRectangle(cornerRadius: .tw_2)
                                .stroke(Color.gray300, lineWidth: 1)
                        )
                        .font(.textBase()).textColor(.gray900)
                }
                """
            )
        }
    }
}

// MARK: - 徽章组件演示区域
struct BadgeDemoSection: View {
    var body: some View {
        VStack(spacing: .tw_6) {
            ComponentDemo(
                title: "徽章标签",
                description: "不同颜色和状态的徽章组件",
                effect: {
                    HStack(spacing: .tw_3) {
                        Text("新功能")
                            .px(.tw_3)
                            .py(.tw_1)
                            .bg(.blue600)
                            .textColor(.white)
                            .font(.textXs())
                            .fontWeight(.medium)
                            .rounded(.tw_2)
                        
                        Text("热门")
                            .px(.tw_3)
                            .py(.tw_1)
                            .bg(.red600)
                            .textColor(.white)
                            .font(.textXs())
                            .fontWeight(.medium)
                            .rounded(.tw_2)
                        
                        Text("推荐")
                            .px(.tw_3)
                            .py(.tw_1)
                            .bg(.green600)
                            .textColor(.white)
                            .font(.textXs())
                            .fontWeight(.medium)
                            .rounded(.tw_2)
                        
                        Text("限时")
                            .px(.tw_3)
                            .py(.tw_1)
                            .bg(.yellow500)
                            .textColor(.white)
                            .font(.textXs())
                            .fontWeight(.medium)
                            .rounded(.tw_2)
                    }
                },
                originalCode: """
                HStack(spacing: 12) {
                    Text("新功能")
                        .padding(.horizontal, 12)
                        .padding(.vertical, 4)
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .font(.system(size: 12, weight: .medium))
                        .cornerRadius(8)
                    
                    Text("热门")
                        .padding(.horizontal, 12)
                        .padding(.vertical, 4)
                        .background(Color.red)
                        .foregroundColor(.white)
                        .font(.system(size: 12, weight: .medium))
                        .cornerRadius(8)
                    
                    Text("推荐")
                        .padding(.horizontal, 12)
                        .padding(.vertical, 4)
                        .background(Color.green)
                        .foregroundColor(.white)
                        .font(.system(size: 12, weight: .medium))
                        .cornerRadius(8)
                    
                    Text("限时")
                        .padding(.horizontal, 12)
                        .padding(.vertical, 4)
                        .background(Color.yellow)
                        .foregroundColor(.white)
                        .font(.system(size: 12, weight: .medium))
                        .cornerRadius(8)
                }
                """,
                tailwindCode: """
                HStack(spacing: .tw_3) {
                    Text("新功能")
                        .px(.tw_3).py(.tw_1)
                        .bg(.blue600).textColor(.white)
                        .font(.textXs()).fontWeight(.medium)
                        .rounded(.tw_2)
                    
                    Text("热门")
                        .px(.tw_3).py(.tw_1)
                        .bg(.red600).textColor(.white)
                        .font(.textXs()).fontWeight(.medium)
                        .rounded(.tw_2)
                    
                    Text("推荐")
                        .px(.tw_3).py(.tw_1)
                        .bg(.green600).textColor(.white)
                        .font(.textXs()).fontWeight(.medium)
                        .rounded(.tw_2)
                    
                    Text("限时")
                        .px(.tw_3).py(.tw_1)
                        .bg(.yellow500).textColor(.white)
                        .font(.textXs()).fontWeight(.medium)
                        .rounded(.tw_2)
                }
                """
            )
        }
    }
}

// MARK: - 手风琴组件演示区域
struct AccordionDemoSection: View {
    var body: some View {
        VStack(spacing: .tw_6) {
            ComponentDemo(
                title: "手风琴组件",
                description: "可展开折叠的内容区域",
                effect: {
                    Text("手风琴组件演示")
                        .p(.tw_4)
                        .bg(.blue100)
                        .rounded(.tw_2)
                },
                originalCode: """
                // 原始SwiftUI手风琴实现
                DisclosureGroup("展开内容") {
                    Text("这是展开的内容")
                }
                """,
                tailwindCode: """
                // TailwindCSS手风琴实现
                DisclosureGroup("展开内容") {
                    Text("这是展开的内容")
                        .p(.tw_4)
                        .bg(.gray50)
                }
                """
            )
        }
    }
}

// MARK: - Flex布局演示区域
struct FlexDemoSection: View {
    var body: some View {
        VStack(spacing: .tw_6) {
            ComponentDemo(
                title: "Flex布局",
                description: "灵活的布局方式",
                effect: {
                    HStack(spacing: .tw_2) {
                        ForEach(1...3, id: \.self) { index in
                            Text(String(index))
                                .frame(width: 40, height: 40)
                                .bg(.blue600)
                                .textColor(.white)
                                .rounded(.tw_2)
                        }
                    }
                },
                originalCode: """
                HStack(spacing: 8) {
                    ForEach(1...3, id: \\.self) { index in
                        Text(String(index))
                            .frame(width: 40, height: 40)
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(8)
                    }
                }
                """,
                tailwindCode: """
                HStack(spacing: .tw_2) {
                    ForEach(1...3, id: \\.self) { index in
                        Text(String(index))
                            .frame(width: 40, height: 40)
                            .bg(.blue600)
                            .textColor(.white)
                            .rounded(.tw_2)
                    }
                }
                """
            )
        }
    }
}

// MARK: - Grid布局演示区域
struct GridDemoSection: View {
    var body: some View {
        VStack(spacing: .tw_6) {
            ComponentDemo(
                title: "Grid布局",
                description: "网格布局系统",
                effect: {
                    LazyVGrid(columns: [
                        GridItem(.flexible()),
                        GridItem(.flexible())
                    ], spacing: .tw_2) {
                        ForEach(1...4, id: \.self) { index in
                            Text(String(index))
                                .frame(height: 40)
                                .wFull()
                                .bg(.green600)
                                .textColor(.white)
                                .rounded(.tw_2)
                        }
                    }
                },
                originalCode: """
                LazyVGrid(columns: [
                    GridItem(.flexible()),
                    GridItem(.flexible())
                ], spacing: 8) {
                    ForEach(1...4, id: \\.self) { index in
                        Text(String(index))
                            .frame(height: 40)
                            .frame(maxWidth: .infinity)
                            .background(Color.green)
                            .foregroundColor(.white)
                            .cornerRadius(8)
                    }
                }
                """,
                tailwindCode: """
                LazyVGrid(columns: [
                    GridItem(.flexible()),
                    GridItem(.flexible())
                ], spacing: .tw_2) {
                    ForEach(1...4, id: \\.self) { index in
                        Text(String(index))
                            .frame(height: 40)
                            .wFull()
                            .bg(.green600)
                            .textColor(.white)
                            .rounded(.tw_2)
                    }
                }
                """
            )
        }
    }
}

// MARK: - 间距系统演示区域
struct SpacingDemoSection: View {
    var body: some View {
        VStack(spacing: .tw_6) {
            ComponentDemo(
                title: "间距系统",
                description: "统一的间距规范",
                effect: {
                    VStack(spacing: .tw_4) {
                        Text("tw_2 (8px)")
                            .p(.tw_2)
                            .bg(.red100)
                            .rounded(.tw_1)
                        
                        Text("tw_4 (16px)")
                            .p(.tw_4)
                            .bg(.green100)
                            .rounded(.tw_1)
                        
                        Text("tw_6 (24px)")
                            .p(.tw_6)
                            .bg(.blue100)
                            .rounded(.tw_1)
                    }
                },
                originalCode: """
                VStack(spacing: 16) {
                    Text("8px padding")
                        .padding(8)
                        .background(Color.red.opacity(0.1))
                    
                    Text("16px padding")
                        .padding(16)
                        .background(Color.green.opacity(0.1))
                    
                    Text("24px padding")
                        .padding(24)
                        .background(Color.blue.opacity(0.1))
                }
                """,
                tailwindCode: """
                VStack(spacing: .tw_4) {
                    Text("tw_2 (8px)")
                        .p(.tw_2)
                        .bg(.red100)
                    
                    Text("tw_4 (16px)")
                        .p(.tw_4)
                        .bg(.green100)
                    
                    Text("tw_6 (24px)")
                        .p(.tw_6)
                        .bg(.blue100)
                }
                """
            )
        }
    }
}

// MARK: - 表单演示区域
struct FormDemoSection: View {
    @State private var name = ""
    @State private var email = ""
    
    var body: some View {
        VStack(spacing: .tw_6) {
            ComponentDemo(
                title: "表单验证",
                description: "带验证的表单组件",
                effect: {
                    VStack(spacing: .tw_4) {
                        TextField("姓名", text: $name)
                            .px(.tw_4)
                            .py(.tw_3)
                            .bg(.white)
                            .overlay(
                                RoundedRectangle(cornerRadius: .tw_2)
                                    .stroke(Color.gray300, lineWidth: 1)
                            )
                        
                        TextField("邮箱", text: $email)
                            .px(.tw_4)
                            .py(.tw_3)
                            .bg(.white)
                            .overlay(
                                RoundedRectangle(cornerRadius: .tw_2)
                                    .stroke(Color.gray300, lineWidth: 1)
                            )
                        
                        Button("提交") { }
                            .wFull()
                            .py(.tw_3)
                            .bg(.blue600)
                            .textColor(.white)
                            .rounded(.tw_2)
                    }
                },
                originalCode: """
                VStack(spacing: 16) {
                    TextField("姓名", text: $name)
                        .padding()
                        .background(Color.white)
                        .overlay(RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.gray))
                    
                    TextField("邮箱", text: $email)
                        .padding()
                        .background(Color.white)
                        .overlay(RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.gray))
                    
                    Button("提交") { }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(8)
                }
                """,
                tailwindCode: """
                VStack(spacing: .tw_4) {
                    TextField("姓名", text: $name)
                        .px(.tw_4).py(.tw_3)
                        .bg(.white)
                        .overlay(RoundedRectangle(cornerRadius: .tw_2)
                            .stroke(Color.gray300, lineWidth: 1))
                    
                    TextField("邮箱", text: $email)
                        .px(.tw_4).py(.tw_3)
                        .bg(.white)
                        .overlay(RoundedRectangle(cornerRadius: .tw_2)
                            .stroke(Color.gray300, lineWidth: 1))
                    
                    Button("提交") { }
                        .wFull().py(.tw_3)
                        .bg(.blue600).textColor(.white)
                        .rounded(.tw_2)
                }
                """
            )
        }
    }
}

// MARK: - Tab导航演示区域
struct TabDemoSection: View {
    @State private var selectedTab = 0
    
    var body: some View {
        VStack(spacing: .tw_6) {
            ComponentDemo(
                title: "Tab导航",
                description: "选项卡导航组件",
                effect: {
                    VStack(spacing: .tw_4) {
                        HStack(spacing: .tw_1) {
                            ForEach(0..<3, id: \.self) { index in
                                Button("Tab \(index + 1)") {
                                    selectedTab = index
                                }
                                .px(.tw_4)
                                .py(.tw_2)
                                .bg(selectedTab == index ? .blue600 : .gray200)
                                .textColor(selectedTab == index ? .white : .gray600)
                                .rounded(.tw_2)
                            }
                        }
                        
                        Text("当前选中: Tab \(selectedTab + 1)")
                            .p(.tw_4)
                            .bg(.gray100)
                            .rounded(.tw_2)
                    }
                },
                originalCode: """
                VStack {
                    HStack {
                        ForEach(0..<3, id: \\.self) { index in
                            Button("Tab " + String(index + 1)) {
                                selectedTab = index
                            }
                            .padding()
                            .background(selectedTab == index ? 
                                Color.blue : Color.gray.opacity(0.2))
                            .foregroundColor(selectedTab == index ? 
                                .white : .gray)
                            .cornerRadius(8)
                        }
                    }
                        Text("当前选中: Tab \(selectedTab + 1)")
                }
                """,
                tailwindCode: """
                VStack(spacing: .tw_4) {
                    HStack(spacing: .tw_1) {
                        ForEach(0..<3, id: \\.self) { index in
                            Button("Tab " + String(index + 1)) {
                                selectedTab = index
                            }
                            .px(.tw_4).py(.tw_2)
                            .bg(selectedTab == index ? .blue600 : .gray200)
                            .textColor(selectedTab == index ? .white : .gray600)
                            .rounded(.tw_2)
                        }
                    }
                        Text("当前选中: Tab \(selectedTab + 1)")
                        .p(.tw_4).bg(.gray100).rounded(.tw_2)
                }
                """
            )
        }
    }
}

// MARK: - 面包屑导航演示区域
struct BreadcrumbDemoSection: View {
    var body: some View {
        VStack(spacing: .tw_6) {
            ComponentDemo(
                title: "面包屑导航",
                description: "页面路径导航组件",
                effect: {
                    HStack(spacing: .tw_2) {
                        Text("首页")
                            .textColor(.blue600)
                        
                        Text("/")
                            .textColor(.gray400)
                        
                        Text("产品")
                            .textColor(.blue600)
                        
                        Text("/")
                            .textColor(.gray400)
                        
                        Text("详情")
                            .textColor(.gray600)
                    }
                    .font(.textSm())
                },
                originalCode: """
                HStack(spacing: 8) {
                    Text("首页")
                        .foregroundColor(.blue)
                    Text("/")
                        .foregroundColor(.gray)
                    Text("产品")
                        .foregroundColor(.blue)
                    Text("/")
                        .foregroundColor(.gray)
                    Text("详情")
                        .foregroundColor(.secondary)
                }
                .font(.system(size: 14))
                """,
                tailwindCode: """
                HStack(spacing: .tw_2) {
                    Text("首页").textColor(.blue600)
                    Text("/").textColor(.gray400)
                    Text("产品").textColor(.blue600)
                    Text("/").textColor(.gray400)
                    Text("详情").textColor(.gray600)
                }
                .font(.textSm())
                """
            )
        }
    }
}

// MARK: - 警告对话框演示区域
struct AlertDemoSection: View {
    @State private var showAlert = false
    
    var body: some View {
        VStack(spacing: .tw_6) {
            ComponentDemo(
                title: "警告对话框",
                description: "确认和警告对话框",
                effect: {
                    VStack(spacing: .tw_4) {
                        Button("显示警告") {
                            showAlert = true
                        }
                        .px(.tw_6)
                        .py(.tw_3)
                        .bg(.red600)
                        .textColor(.white)
                        .rounded(.tw_2)
                        
                        if showAlert {
                            VStack(spacing: .tw_3) {
                                Text("⚠️ 警告")
                                    .font(.textLg())
                                    .fontWeight(.semibold)
                                
                                Text("此操作无法撤销，确定要继续吗？")
                                    .font(.textSm())
                                    .textColor(.gray600)
                                
                                HStack(spacing: .tw_3) {
                                    Button("取消") {
                                        showAlert = false
                                    }
                                    .px(.tw_4)
                                    .py(.tw_2)
                                    .bg(.gray200)
                                    .textColor(.gray700)
                                    .rounded(.tw_2)
                                    
                                    Button("确定") {
                                        showAlert = false
                                    }
                                    .px(.tw_4)
                                    .py(.tw_2)
                                    .bg(.red600)
                                    .textColor(.white)
                                    .rounded(.tw_2)
                                }
                            }
                            .p(.tw_4)
                            .bg(.white)
                            .rounded(.tw_3)
                            .shadowMd()
                        }
                    }
                },
                originalCode: """
                VStack {
                    Button("显示警告") { showAlert = true }
                        .padding(.horizontal, 24)
                        .padding(.vertical, 12)
                        .background(Color.red)
                        .foregroundColor(.white)
                        .cornerRadius(8)
                    
                    if showAlert {
                        VStack(spacing: 12) {
                            Text("⚠️ 警告")
                                .font(.system(size: 18, weight: .semibold))
                            Text("此操作无法撤销...")
                                .font(.system(size: 14))
                                .foregroundColor(.secondary)
                            HStack {
                                Button("取消") { showAlert = false }
                                Button("确定") { showAlert = false }
                            }
                        }
                        .padding()
                        .background(Color.white)
                        .cornerRadius(12)
                        .shadow(radius: 8)
                    }
                }
                """,
                tailwindCode: """
                VStack(spacing: .tw_4) {
                    Button("显示警告") { showAlert = true }
                        .px(.tw_6).py(.tw_3)
                        .bg(.red600).textColor(.white)
                        .rounded(.tw_2)
                    
                    if showAlert {
                        VStack(spacing: .tw_3) {
                            Text("⚠️ 警告")
                                .font(.textLg()).fontWeight(.semibold)
                            Text("此操作无法撤销...")
                                .font(.textSm()).textColor(.gray600)
                            HStack(spacing: .tw_3) {
                                Button("取消") { showAlert = false }
                                    .px(.tw_4).py(.tw_2)
                                    .bg(.gray200).textColor(.gray700)
                                    .rounded(.tw_2)
                                Button("确定") { showAlert = false }
                                    .px(.tw_4).py(.tw_2)
                                    .bg(.red600).textColor(.white)
                                    .rounded(.tw_2)
                            }
                        }
                        .p(.tw_4).bg(.white)
                        .rounded(.tw_3).shadowMd()
                    }
                }
                """
            )
        }
    }
}

// MARK: - 消息提示演示区域
struct ToastDemoSection: View {
    @State private var showToast = false
    
    var body: some View {
        VStack(spacing: .tw_6) {
            ComponentDemo(
                title: "消息提示",
                description: "临时消息提示组件",
                effect: {
                    VStack(spacing: .tw_4) {
                        Button("显示提示") {
                            showToast = true
                            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                                showToast = false
                            }
                        }
                        .px(.tw_6)
                        .py(.tw_3)
                        .bg(.green600)
                        .textColor(.white)
                        .rounded(.tw_2)
                        
                        if showToast {
                            HStack(spacing: .tw_3) {
                                Text("✅")
                                Text("操作成功!")
                                    .font(.textSm())
                                    .textColor(.green800)
                                Spacer()
                            }
                            .p(.tw_3)
                            .bg(.green100)
                            .rounded(.tw_2)
                        }
                    }
                },
                originalCode: """
                VStack {
                    Button("显示提示") {
                        showToast = true
                        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                            showToast = false
                        }
                    }
                    .padding(.horizontal, 24)
                    .padding(.vertical, 12)
                    .background(Color.green)
                    .foregroundColor(.white)
                    .cornerRadius(8)
                    
                    if showToast {
                        HStack {
                            Text("✅")
                            Text("操作成功!")
                                .font(.system(size: 14))
                                .foregroundColor(.green)
                            Spacer()
                        }
                        .padding(12)
                        .background(Color.green.opacity(0.1))
                        .cornerRadius(8)
                    }
                }
                """,
                tailwindCode: """
                VStack(spacing: .tw_4) {
                    Button("显示提示") {
                        showToast = true
                        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                            showToast = false
                        }
                    }
                    .px(.tw_6).py(.tw_3)
                    .bg(.green600).textColor(.white)
                    .rounded(.tw_2)
                    
                    if showToast {
                        HStack(spacing: .tw_3) {
                            Text("✅")
                            Text("操作成功!")
                                .font(.textSm()).textColor(.green800)
                            Spacer()
                        }
                        .p(.tw_3).bg(.green100).rounded(.tw_2)
                    }
                }
                """
            )
        }
    }
}

// MARK: - 通用组件演示结构
struct ComponentDemo<Content: View>: View {
    let title: String
    let description: String
    let content: Content
    let originalCode: String
    let tailwindCode: String
    
    init(
        title: String,
        description: String,
        @ViewBuilder effect: () -> Content,
        originalCode: String,
        tailwindCode: String
    ) {
        self.title = title
        self.description = description
        self.content = effect()
        self.originalCode = originalCode
        self.tailwindCode = tailwindCode
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: .tw_6) {
            // 标题和描述
            VStack(alignment: .leading, spacing: .tw_2) {
                Text(title)
                    .font(.text2Xl())
                    .fontWeight(.bold)
                    .textColor(.gray900)
                
                Text(description)
                    .font(.textBase())
                    .textColor(.gray600)
            }
            
            // 第一行：实际效果
            VStack(alignment: .leading, spacing: .tw_4) {
                Text("🎯 实际效果")
                    .font(.textLg())
                    .fontWeight(.semibold)
                    .textColor(.gray800)
                
                VStack {
                    content
                }
                .p(.tw_6)
                .bg(.white)
                .rounded(.tw_3)
                .shadowSm()
            }
            
            // 第二行：原始SwiftUI写法
            VStack(alignment: .leading, spacing: .tw_3) {
                HStack(spacing: .tw_2) {
                    Circle()
                        .fill(Color.orange)
                        .frame(width: 8, height: 8)
                    
                    Text("原始 SwiftUI")
                        .font(.textBase())
                        .fontWeight(.semibold)
                        .textColor(.gray800)
                }
                
                DemoCodeBlock(originalCode)
            }
            
            // 第三行：TailwindCSS写法
            VStack(alignment: .leading, spacing: .tw_3) {
                HStack(spacing: .tw_2) {
                    Circle()
                        .fill(Color.green600)
                        .frame(width: 8, height: 8)
                    
                    Text("TailwindCSS")
                        .font(.textBase())
                        .fontWeight(.semibold)
                        .textColor(.gray800)
                }
                
                DemoCodeBlock(tailwindCode)
            }
        }
        .p(.tw_6)
        .bg(.white)
        .rounded(.tw_3)
        .shadowMd()
    }
}

// MARK: - 代码块组件
struct DemoCodeBlock: View {
    let code: String
    
    init(_ code: String) {
        self.code = code
    }
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            Text(code)
                .font(.system(size: 12, design: .monospaced))
                .textColor(.gray700)
                .p(.tw_4)
                .bg(.gray100)
                .rounded(.tw_2)
        }
    }
}

// MARK: - 对比指示器
struct ComparisonIndicator: View {
    var body: some View {
        HStack(spacing: .tw_4) {
            HStack(spacing: .tw_2) {
                Circle()
                    .fill(Color.orange)
                    .frame(width: 8, height: 8)
                Text("传统")
                    .font(.textSm())
                    .textColor(.gray600)
            }
            
            Text("vs")
                .font(.textSm())
                .fontWeight(.medium)
                .textColor(.gray400)
            
            HStack(spacing: .tw_2) {
                Circle()
                    .fill(Color.green600)
                    .frame(width: 8, height: 8)
                Text("TW")
                    .font(.textSm())
                    .textColor(.gray600)
            }
        }
        .px(.tw_4)
        .py(.tw_2)
        .bg(.white)
        .rounded(.tw_3)
        .shadowSm()
    }
}

#Preview {
    NavigationView {
        DemoDetailView(example: .buttonDemo)
    }
}