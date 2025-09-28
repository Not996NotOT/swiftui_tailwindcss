//
//  DemoMainView.swift
//  Example
//
//  Created by zhangxing on 2025/9/28.
//  SwiftUI TailwindCSS Demo主页面
//

import SwiftUI

struct DemoMainView: View {
    @State private var selectedCategory: DemoCategory = .components
    
    var body: some View {
        NavigationView {
            // 左侧目录
            DemoSidebar(selectedCategory: $selectedCategory)
            
            // 右侧内容
            DemoContentView(category: selectedCategory)
        }
        .navigationViewStyle(DoubleColumnNavigationViewStyle())
    }
}

// MARK: - Demo分类
enum DemoCategory: String, CaseIterable, Identifiable {
    case components = "Components"
    case layout = "Layout"
    case forms = "Forms"
    case navigation = "Navigation"
    case feedback = "Feedback"
    
    var id: String { rawValue }
    
    var icon: String {
        switch self {
        case .components: return "cube.box.fill"
        case .layout: return "rectangle.3.group.fill"
        case .forms: return "doc.text.fill"
        case .navigation: return "list.bullet.rectangle"
        case .feedback: return "bell.fill"
        }
    }
    
    var examples: [DemoExample] {
        switch self {
        case .components:
            return [
                .buttonDemo,
                .cardDemo,
                .accordionDemo,
                .badgeDemo
            ]
        case .layout:
            return [
                .flexDemo,
                .gridDemo,
                .spacingDemo
            ]
        case .forms:
            return [
                .inputDemo,
                .formDemo
            ]
        case .navigation:
            return [
                .tabDemo,
                .breadcrumbDemo
            ]
        case .feedback:
            return [
                .alertDemo,
                .toastDemo
            ]
        }
    }
}

// MARK: - Demo示例
enum DemoExample: String, CaseIterable, Identifiable {
    case buttonDemo = "Button"
    case cardDemo = "Card"
    case accordionDemo = "Accordion"
    case badgeDemo = "Badge"
    case flexDemo = "Flex Layout"
    case gridDemo = "Grid Layout"
    case spacingDemo = "Spacing System"
    case inputDemo = "Input Field"
    case formDemo = "Form Validation"
    case tabDemo = "Tab Navigation"
    case breadcrumbDemo = "Breadcrumb"
    case alertDemo = "Alert Dialog"
    case toastDemo = "Toast Message"
    
    var id: String { rawValue }
    
    var description: String {
        switch self {
        case .buttonDemo:
            return "展示不同样式和尺寸的按钮组件"
        case .cardDemo:
            return "卡片容器组件，支持阴影和边框样式"
        case .accordionDemo:
            return "手风琴组件，可展开收起的内容区域"
        case .badgeDemo:
            return "徽章组件，用于显示状态和数量"
        case .flexDemo:
            return "弹性布局系统的使用方法"
        case .gridDemo:
            return "网格布局系统的实现"
        case .spacingDemo:
            return "统一的间距系统演示"
        case .inputDemo:
            return "输入框组件的各种状态"
        case .formDemo:
            return "表单验证和提交的完整示例"
        case .tabDemo:
            return "标签页导航组件"
        case .breadcrumbDemo:
            return "面包屑导航组件"
        case .alertDemo:
            return "警告对话框组件"
        case .toastDemo:
            return "消息提示组件"
        }
    }
}

// MARK: - 侧边栏
struct DemoSidebar: View {
    @Binding var selectedCategory: DemoCategory
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // 标题
            VStack(alignment: .leading, spacing: .tw_2) {
                Text("SwiftUI TailwindCSS")
                    .font(.text2Xl())
                    .fontWeight(.bold)
                    .textColor(.gray900)
                
                Text("组件演示")
                    .font(.textBase())
                    .textColor(.gray600)
            }
            .p(.tw_6)
            .bg(.blue50)
            
            // 分类列表
            ScrollView(.vertical) {
                LazyVStack(spacing: .tw_2) {
                    ForEach(DemoCategory.allCases) { category in
                        DemoCategoryRow(
                            category: category,
                            isSelected: selectedCategory == category
                        ) {
                            selectedCategory = category
                        }
                    }
                }
                .p(.tw_4)
            }
            
            Spacer()
        }
        .bg(.white)
        .frame(minWidth: 280, maxWidth: 320)
    }
}

struct DemoCategoryRow: View {
    let category: DemoCategory
    let isSelected: Bool
    let onTap: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: .tw_3) {
            // 分类标题
            Button(action: onTap) {
                HStack(spacing: .tw_3) {
                    Image(systemName: category.icon)
                        .font(.textLg())
                        .textColor(isSelected ? .blue600 : .gray600)
                    
                    Text(category.rawValue)
                        .font(.textBase())
                        .fontWeight(.medium)
                        .textColor(isSelected ? .blue600 : .gray900)
                    
                    Spacer()
                    
                    Text("\(category.examples.count)")
                        .font(.textSm())
                        .fontWeight(.medium)
                        .textColor(.gray500)
                        .px(.tw_2)
                        .py(.tw_1)
                        .bg(.gray100)
                        .rounded(4)
                }
                .p(.tw_3)
                .bg(isSelected ? Color.blue50 : Color.clear)
                .rounded(6)
            }
            .buttonStyle(PlainButtonStyle())
            
            // 示例列表
            if isSelected {
                VStack(spacing: .tw_1) {
                    ForEach(category.examples) { example in
                        NavigationLink(destination: DemoDetailView(example: example)) {
                            HStack(spacing: .tw_3) {
                                Circle()
                                    .fill(Color.gray300)
                                    .frame(width: 6, height: 6)
                                
                                Text(example.rawValue)
                                    .font(.textSm())
                                    .textColor(.gray700)
                                
                                Spacer()
                            }
                            .px(.tw_6)
                            .py(.tw_2)
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
            }
        }
    }
}

// MARK: - 内容区域
struct DemoContentView: View {
    let category: DemoCategory
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // 分类标题
            VStack(alignment: .leading, spacing: .tw_3) {
                HStack(spacing: .tw_3) {
                    Image(systemName: category.icon)
                        .font(.text3Xl())
                        .textColor(.blue600)
                    
                    VStack(alignment: .leading, spacing: .tw_1) {
                        Text(category.rawValue)
                            .font(.text3Xl())
                            .fontWeight(.bold)
                            .textColor(.gray900)
                        
                        Text("\(category.examples.count) 个示例")
                            .font(.textBase())
                            .textColor(.gray600)
                    }
                }
                
                Text("选择左侧的示例来查看详细的代码对比和演示")
                    .font(.textLg())
                    .textColor(.gray600)
            }
            .p(.tw_8)
            .bg(.gray50)
            
            // 示例网格
            ScrollView(.vertical) {
                LazyVGrid(columns: [
                    GridItem(.flexible(), spacing: .tw_4),
                    GridItem(.flexible(), spacing: .tw_4)
                ], spacing: .tw_6) {
                    ForEach(category.examples) { example in
                        NavigationLink(destination: DemoDetailView(example: example)) {
                            DemoExampleCard(example: example)
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
                .p(.tw_6)
            }
        }
        .bg(.white)
    }
}

struct DemoExampleCard: View {
    let example: DemoExample
    
    var body: some View {
        VStack(alignment: .leading, spacing: .tw_4) {
            // 预览区域
            VStack {
                DemoPreview(example: example)
            }
            .frame(height: 120)
            .bg(.gray50)
            .rounded(8)
            
            // 信息
            VStack(alignment: .leading, spacing: .tw_2) {
                Text(example.rawValue)
                    .font(.textLg())
                    .fontWeight(.semibold)
                    .textColor(.gray900)
                
                Text(example.description)
                    .font(.textSm())
                    .textColor(.gray600)
                    .lineLimit(2)
            }
        }
        .p(.tw_4)
        .bg(.white)
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .stroke(Color.gray200, lineWidth: 1)
        )
        .rounded(8)
        .shadowSm()
    }
}

// MARK: - 示例预览
struct DemoPreview: View {
    let example: DemoExample
    
    var body: some View {
        switch example {
        case .buttonDemo:
            HStack(spacing: .tw_2) {
                Button("Primary") { }
                    .px(.tw_3)
                    .py(.tw_2)
                    .bg(.blue600)
                    .textColor(.white)
                    .font(.textSm())
                    .fontWeight(.medium)
                    .rounded(.tw_2)
                
                Button("Secondary") { }
                    .px(.tw_3)
                    .py(.tw_2)
                    .bg(.gray600)
                    .textColor(.white)
                    .font(.textSm())
                    .fontWeight(.medium)
                    .rounded(.tw_2)
                
                Button("Outline") { }
                    .px(.tw_3)
                    .py(.tw_2)
                    .bg(.clear)
                    .textColor(.blue600)
                    .font(.textSm())
                    .fontWeight(.medium)
                    .rounded(.tw_2)
                    .overlay(
                        RoundedRectangle(cornerRadius: .tw_2)
                            .stroke(Color.blue600, lineWidth: 1)
                    )
            }
            
        case .cardDemo:
            VStack(spacing: .tw_2) {
                Text("Card Title")
                    .font(.textBase())
                    .fontWeight(.semibold)
                    .textColor(.gray900)
                Text("Card content...")
                    .font(.textSm())
                    .textColor(.gray600)
            }
            .p(.tw_4)
            .bg(.white)
            .rounded(.tw_2)
            .shadowSm()
            .frame(width: 150)
            
        case .accordionDemo:
            VStack(spacing: .tw_2) {
                HStack {
                    Text("Accordion Item")
                        .font(.textSm())
                        .fontWeight(.medium)
                    Spacer()
                    Image(systemName: "chevron.down")
                        .font(.system(size: 10))
                        .textColor(.gray600)
                }
                .px(.tw_3)
                .py(.tw_2)
                .bg(.gray100)
                .rounded(4)
                
                Rectangle()
                    .fill(Color.gray200)
                    .frame(height: 1)
            }
            .frame(width: 140)
            
        case .badgeDemo:
            HStack(spacing: .tw_2) {
                BadgePreview(text: "New", color: .blue600)
                BadgePreview(text: "Hot", color: .red600)
                BadgePreview(text: "3", color: .green600)
            }
            
        default:
            VStack {
                Image(systemName: "rectangle.dashed")
                    .font(.text2Xl())
                    .textColor(.gray400)
                Text("预览")
                    .font(.textSm())
                    .textColor(.gray500)
            }
        }
    }
}

struct BadgePreview: View {
    let text: String
    let color: Color
    
    var body: some View {
        Text(text)
            .font(.system(size: 10))
            .fontWeight(.medium)
            .textColor(.white)
            .px(.tw_2)
            .py(.tw_1)
            .bg(color)
            .rounded(4)
    }
}

#Preview {
    DemoMainView()
}
