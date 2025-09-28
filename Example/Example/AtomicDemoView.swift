//
//  AtomicDemoView.swift
//  Example
//
//  TailwindCSS 原子化语法演示
//  展示原始SwiftUI vs TailwindCSS原子化写法的对比
//

import SwiftUI

struct AtomicDemoView: View {
    var body: some View {
        NavigationView {
            ScrollView(.vertical) {
                LazyVStack(spacing: .tw_8) {
                    // 按钮示例
                    AtomicExample(
                        title: "按钮组件",
                        description: "Primary按钮的不同实现方式",
                        content: {
                        // 示例效果
                        Button("Primary Button") { }
                            .px(.tw_6)
                            .py(.tw_3)
                            .bg(.blue600)
                            .textColor(.white)
                            .font(.textBase())
                            .fontWeight(.medium)
                            .rounded(.tw_2)
                            .shadowSm()
                        }, originalCode: {
                        CodeBlock("""
                        Button("Primary Button") { }
                            .font(.system(size: 16, weight: .medium))
                            .foregroundColor(.white)
                            .padding(.horizontal, 24)
                            .padding(.vertical, 12)
                            .background(Color.blue)
                            .cornerRadius(8)
                            .shadow(color: .black.opacity(0.1), 
                                   radius: 3, x: 0, y: 1)
                        """)
                        }, tailwindCode: {
                        CodeBlock("""
                        Button("Primary Button") { }
                            .px(.tw_6)
                            .py(.tw_3)
                            .bg(.blue600)
                            .textColor(.white)
                            .font(.textBase())
                            .fontWeight(.medium)
                            .rounded(.tw_2)
                            .shadowSm()
                        """)
                        })
                    
                    // 卡片示例
                    AtomicExample(
                        title: "卡片容器",
                        description: "带阴影和圆角的卡片布局",
                        content: {
                        // 示例效果
                        VStack(alignment: .leading, spacing: .tw_3) {
                            Text("卡片标题")
                                .font(.textXl())
                                .fontWeight(.semibold)
                                .textColor(.gray900)
                            
                            Text("这是卡片的内容描述，展示了TailwindCSS的原子化样式写法。")
                                .font(.textBase())
                                .textColor(.gray600)
                                .lineLimit(nil)
                        }
                        .p(.tw_6)
                        .bg(.white)
                        .rounded(.tw_3)
                        .shadowMd()
                        .frame(maxWidth: .infinity, alignment: .leading)
                        }, originalCode: {
                        CodeBlock("""
                        VStack(alignment: .leading, spacing: 12) {
                            Text("卡片标题")
                                .font(.system(size: 20, weight: .semibold))
                                .foregroundColor(.primary)
                            
                            Text("这是卡片的内容描述...")
                                .font(.system(size: 16))
                                .foregroundColor(.secondary)
                                .lineLimit(nil)
                        }
                        .padding(24)
                        .background(Color.white)
                        .cornerRadius(12)
                        .shadow(color: .black.opacity(0.1), 
                               radius: 6, x: 0, y: 2)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        """)
                        }, tailwindCode: {
                        CodeBlock("""
                        VStack(alignment: .leading, spacing: .tw_3) {
                            Text("卡片标题")
                                .font(.textXl())
                                .fontWeight(.semibold)
                                .textColor(.gray900)
                            
                            Text("这是卡片的内容描述...")
                                .font(.textBase())
                                .textColor(.gray600)
                                .lineLimit(nil)
                        }
                        .p(.tw_6)
                        .bg(.white)
                        .rounded(.tw_3)
                        .shadowMd()
                        .frame(maxWidth: .infinity, alignment: .leading)
                        """)
                        })
                    
                    // 输入框示例
                    AtomicExample(
                        title: "输入框",
                        description: "带边框和焦点状态的输入框",
                        content: {
                        // 示例效果
                        TextField("请输入邮箱地址", text: .constant(""))
                            .px(.tw_4)
                            .py(.tw_3)
                            .bg(.white)
                            .overlay(
                                RoundedRectangle(cornerRadius: .tw_2)
                                    .stroke(Color.gray300, lineWidth: 1)
                            )
                            .font(.textBase())
                            .textColor(.gray900)
                        }, originalCode: {
                        CodeBlock("""
                        TextField("请输入邮箱地址", text: .constant(""))
                            .padding(.horizontal, 16)
                            .padding(.vertical, 12)
                            .background(Color.white)
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(Color.gray, lineWidth: 1)
                            )
                            .font(.system(size: 16))
                            .foregroundColor(.primary)
                        """)
                        }, tailwindCode: {
                        CodeBlock("""
                        TextField("请输入邮箱地址", text: .constant(""))
                            .px(.tw_4)
                            .py(.tw_3)
                            .bg(.white)
                            .overlay(
                                RoundedRectangle(cornerRadius: .tw_2)
                                    .stroke(Color.gray300, lineWidth: 1)
                            )
                            .font(.textBase())
                            .textColor(.gray900)
                        """)
                        })
                    
                    // 徽章示例
                    AtomicExample(
                        title: "徽章标签",
                        description: "不同颜色和状态的徽章组件",
                        content: {
                        // 示例效果
                        HStack(spacing: .tw_3) {
                            Text("新功能")
                                .px(.tw_3)
                                .py(.tw_1)
                                .bg(.blue600)
                                .textColor(.white)
                                .font(.textSm())
                                .fontWeight(.medium)
                                .rounded(.tw_2)
                            
                            Text("热门")
                                .px(.tw_3)
                                .py(.tw_1)
                                .bg(.red600)
                                .textColor(.white)
                                .font(.textSm())
                                .fontWeight(.medium)
                                .rounded(.tw_2)
                            
                            Text("3")
                                .px(.tw_2)
                                .py(.tw_1)
                                .bg(.green600)
                                .textColor(.white)
                                .font(.textXs())
                                .fontWeight(.medium)
                                .rounded(.tw_full)
                        }
                        }, originalCode: {
                        CodeBlock("""
                        HStack(spacing: 12) {
                            Text("新功能")
                                .padding(.horizontal, 12)
                                .padding(.vertical, 4)
                                .background(Color.blue)
                                .foregroundColor(.white)
                                .font(.system(size: 14, weight: .medium))
                                .cornerRadius(8)
                            
                            Text("热门")
                                .padding(.horizontal, 12)
                                .padding(.vertical, 4)
                                .background(Color.red)
                                .foregroundColor(.white)
                                .font(.system(size: 14, weight: .medium))
                                .cornerRadius(8)
                        }
                        """)
                        }, tailwindCode: {
                        CodeBlock("""
                        HStack(spacing: .tw_3) {
                            Text("新功能")
                                .px(.tw_3)
                                .py(.tw_1)
                                .bg(.blue600)
                                .textColor(.white)
                                .font(.textSm())
                                .fontWeight(.medium)
                                .rounded(.tw_2)
                            
                            Text("热门")
                                .px(.tw_3)
                                .py(.tw_1)
                                .bg(.red600)
                                .textColor(.white)
                                .font(.textSm())
                                .fontWeight(.medium)
                                .rounded(.tw_2)
                        }
                        """)
                        })
                    
                    // 网格布局示例
                    AtomicExample(
                        title: "网格布局",
                        description: "使用LazyVGrid实现的响应式网格",
                        content: {
                        // 示例效果
                        LazyVGrid(columns: [
                            GridItem(.flexible(), spacing: .tw_3),
                            GridItem(.flexible(), spacing: .tw_3),
                            GridItem(.flexible())
                        ], spacing: .tw_3) {
                            ForEach(1...6, id: \.self) { index in
                                Rectangle()
                                    .fill(Color.blue100)
                                    .frame(height: 60)
                                    .rounded(.tw_2)
                                    .overlay(
                                        Text(String(index))
                                            .font(.textLg())
                                            .fontWeight(.semibold)
                                            .textColor(.blue600)
                                    )
                            }
                        }
                        .p(.tw_4)
                        }, originalCode: {
                        CodeBlock("""
                        LazyVGrid(columns: [
                            GridItem(.flexible(), spacing: 12),
                            GridItem(.flexible(), spacing: 12),
                            GridItem(.flexible())
                        ], spacing: 12) {
                            ForEach(1...6, id: \\.self) { index in
                                Rectangle()
                                    .fill(Color.blue.opacity(0.1))
                                    .frame(height: 60)
                                    .cornerRadius(8)
                                    .overlay(
                                        Text(String(index))
                                            .font(.system(size: 18, weight: .semibold))
                                            .foregroundColor(.blue)
                                    )
                            }
                        }
                        .padding(16)
                        """)
                        }, tailwindCode: {
                        CodeBlock("""
                        LazyVGrid(columns: [
                            GridItem(.flexible(), spacing: .tw_3),
                            GridItem(.flexible(), spacing: .tw_3),
                            GridItem(.flexible())
                        ], spacing: .tw_3) {
                            ForEach(1...6, id: \\.self) { index in
                                Rectangle()
                                    .fill(Color.blue100)
                                    .frame(height: 60)
                                    .rounded(.tw_2)
                                    .overlay(
                                        Text(String(index))
                                            .font(.textLg())
                                            .fontWeight(.semibold)
                                            .textColor(.blue600)
                                    )
                            }
                        }
                        .p(.tw_4)
                        """)
                        })
                }
                .p(.tw_6)
            }
            .bg(.gray50)
            .navigationTitle("原子化语法对比")
        }
    }
}

// MARK: - 原子化示例组件
struct AtomicExample<Content: View, OriginalCode: View, TailwindCode: View>: View {
    let title: String
    let description: String
    let content: Content
    let originalCode: OriginalCode
    let tailwindCode: TailwindCode
    
    init(
        title: String,
        description: String,
        @ViewBuilder content: () -> Content,
        @ViewBuilder originalCode: () -> OriginalCode,
        @ViewBuilder tailwindCode: () -> TailwindCode
    ) {
        self.title = title
        self.description = description
        self.content = content()
        self.originalCode = originalCode()
        self.tailwindCode = tailwindCode()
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
            
            // 示例效果
            VStack(alignment: .leading, spacing: .tw_4) {
                Text("效果预览")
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
            
            // 代码对比
            VStack(alignment: .leading, spacing: .tw_4) {
                // 原始SwiftUI写法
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
                    
                    originalCode
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                
                // TailwindCSS写法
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
                    
                    tailwindCode
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
        .p(.tw_6)
        .bg(.white)
        .rounded(.tw_3)
        .shadowMd()
    }
}

// MARK: - 代码块组件
struct CodeBlock: View {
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
                .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}

#Preview {
    AtomicDemoView()
}
