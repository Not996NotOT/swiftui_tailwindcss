//
//  TailwindDemoView.swift
//  Example
//
//  Created by zhangxing on 2025/9/28.
//  语法对比页面 - 展示传统SwiftUI与TailwindCSS的区别
//

import SwiftUI

struct TailwindDemoView: View {
    @State private var email = ""
    @State private var password = ""
    @State private var showAlert = false
    
    var body: some View {
        ScrollView(.vertical) {
            VStack(spacing: .tw_8) {
                
                // MARK: - 标题区域
                VStack(spacing: .tw_4) {
                    Text("语法对比演示")
                        .font(.text3Xl())
                        .fontWeight(.bold)
                        .textColor(.gray900)
                    
                    Text("体验传统SwiftUI与TailwindCSS的差异")
                        .font(.textLg())
                        .fontWeight(.medium)
                        .textColor(.gray600)
                        .textCenter()
                }
                .p(.tw_6)
                .bg(.blue50)
                .rounded()
                
                // MARK: - 特性介绍
                LazyVGrid(columns: [
                    GridItem(.flexible()),
                    GridItem(.flexible())
                ], spacing: .tw_4) {
                    
                    // 丰富颜色
                    VStack(spacing: .tw_3) {
                        HStack {
                            Image(systemName: "paintpalette.fill")
                                .font(.text2Xl())
                                .textColor(.purple600)
                            Spacer()
                        }
                        
                        VStack(alignment: .leading, spacing: .tw_2) {
                            Text("丰富颜色")
                                .font(.textLg())
                                .fontWeight(.semibold)
                                .textColor(.gray900)
                            
                            Text("完整的颜色系统\ngray50-900, blue50-900")
                                .font(.textSm())
                                .textColor(.gray600)
                        }
                    }
                    .p(.tw_6)
                    .bg(.white)
                    .rounded()
                    .shadowSm()
                    
                    // 原子化修饰符
                    VStack(spacing: .tw_3) {
                        HStack {
                            Image(systemName: "atom")
                                .font(.text2Xl())
                                .textColor(.green600)
                            Spacer()
                        }
                        
                        VStack(alignment: .leading, spacing: .tw_2) {
                            Text("原子化")
                                .font(.textLg())
                                .fontWeight(.semibold)
                                .textColor(.gray900)
                            
                            Text("原子化修饰符\n开箱即用")
                                .font(.textSm())
                                .textColor(.gray600)
                        }
                    }
                    .p(.tw_6)
                    .bg(.white)
                    .rounded()
                    .shadowSm()
                    
                    // 统一间距
                    VStack(spacing: .tw_3) {
                        HStack {
                            Image(systemName: "ruler.fill")
                                .font(.text2Xl())
                                .textColor(.blue600)
                            Spacer()
                        }
                        
                        VStack(alignment: .leading, spacing: .tw_2) {
                            Text("统一间距")
                                .font(.textLg())
                                .fontWeight(.semibold)
                                .textColor(.gray900)
                            
                            Text("基于4px的间距系统\ntw_1, tw_2, tw_4...")
                                .font(.textSm())
                                .textColor(.gray600)
                        }
                    }
                    .p(.tw_6)
                    .bg(.white)
                    .rounded()
                    .shadowSm()
                    
                    // 链式语法
                    VStack(spacing: .tw_3) {
                        HStack {
                            Image(systemName: "link")
                                .font(.text2Xl())
                                .textColor(.orange)
                            Spacer()
                        }
                        
                        VStack(alignment: .leading, spacing: .tw_2) {
                            Text("链式语法")
                                .font(.textLg())
                                .fontWeight(.semibold)
                                .textColor(.gray900)
                            
                            Text("优雅的修饰符调用\n.px().py().bg()")
                                .font(.textSm())
                                .textColor(.gray600)
                        }
                    }
                    .p(.tw_6)
                    .bg(.white)
                    .rounded()
                    .shadowSm()
                }
                
                // MARK: - 按钮对比示例
                VStack(alignment: .leading, spacing: .tw_4) {
                    Text("按钮组件对比")
                        .font(.textXl())
                        .fontWeight(.semibold)
                        .textColor(.gray900)
                    
                    // 传统SwiftUI写法
                    VStack(alignment: .leading, spacing: .tw_3) {
                        Text("🔶 传统 SwiftUI:")
                            .font(.textBase())
                            .fontWeight(.semibold)
                            .textColor(.orange)
                        
                        Text("""
                        Button("登录") { }
                            .font(.system(size: 16, weight: .medium))
                            .foregroundColor(.white)
                            .padding(.horizontal, 24)
                            .padding(.vertical, 12)
                            .background(Color.blue)
                            .cornerRadius(8)
                        """)
                            .font(.system(size: 12, design: .monospaced))
                            .textColor(.gray700)
                            .p(.tw_3)
                            .bg(.gray100)
                            .rounded(.tw_2)
                    }
                    
                    // TailwindCSS写法
                    VStack(alignment: .leading, spacing: .tw_3) {
                        Text("✨ TailwindCSS:")
                            .font(.textBase())
                            .fontWeight(.semibold)
                            .textColor(.green600)
                        
                        Text("""
                        Button("登录") { }
                            .px(.tw_6)
                            .py(.tw_3)
                            .bg(.blue600)
                            .textColor(.white)
                            .font(.textBase())
                            .fontWeight(.medium)
                            .rounded(.tw_2)
                        """)
                            .font(.system(size: 12, design: .monospaced))
                            .textColor(.gray700)
                            .p(.tw_3)
                            .bg(.gray100)
                            .rounded(.tw_2)
                    }
                    
                    // 实际效果展示
                    VStack(alignment: .leading, spacing: .tw_3) {
                        Text("🎯 实际效果:")
                            .font(.textBase())
                            .fontWeight(.semibold)
                            .textColor(.blue600)
                        
                        HStack(spacing: .tw_3) {
                            Button("Primary") { showAlert = true }
                                .px(.tw_6)
                                .py(.tw_3)
                                .bg(.blue600)
                                .textColor(.white)
                                .font(.textBase())
                                .fontWeight(.medium)
                                .rounded(.tw_2)
                                .shadowSm()
                            
                            Button("Outline") { showAlert = true }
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
                            
                            Button("Danger") { showAlert = true }
                                .px(.tw_4)
                                .py(.tw_2)
                                .bg(.red600)
                                .textColor(.white)
                                .font(.textSm())
                                .fontWeight(.medium)
                                .rounded(.tw_2)
                        }
                    }
                }
                .p(.tw_6)
                .bg(.white)
                .rounded()
                .shadowSm()
                
                // MARK: - 输入框对比示例
                VStack(alignment: .leading, spacing: .tw_4) {
                    Text("输入框组件对比")
                        .font(.textXl())
                        .fontWeight(.semibold)
                        .textColor(.gray900)
                    
                    // 传统SwiftUI写法
                    VStack(alignment: .leading, spacing: .tw_3) {
                        Text("🔶 传统 SwiftUI:")
                            .font(.textBase())
                            .fontWeight(.semibold)
                            .textColor(.orange)
                        
                        Text("""
                        TextField("邮箱地址", text: $email)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 12)
                            .background(Color(.systemGray6))
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(Color.gray, lineWidth: 1)
                            )
                        """)
                            .font(.system(size: 12, design: .monospaced))
                            .textColor(.gray700)
                            .p(.tw_3)
                            .bg(.gray100)
                            .rounded(.tw_2)
                    }
                    
                    // TailwindCSS写法
                    VStack(alignment: .leading, spacing: .tw_3) {
                        Text("✨ TailwindCSS:")
                            .font(.textBase())
                            .fontWeight(.semibold)
                            .textColor(.green600)
                        
                        Text("""
                        TextField("邮箱地址", text: $email)
                            .px(.tw_4)
                            .py(.tw_3)
                            .bg(.gray50)
                            .overlay(
                                RoundedRectangle(cornerRadius: .tw_2)
                                    .stroke(Color.gray300, lineWidth: 1)
                            )
                        """)
                            .font(.system(size: 12, design: .monospaced))
                            .textColor(.gray700)
                            .p(.tw_3)
                            .bg(.gray100)
                            .rounded(.tw_2)
                    }
                    
                    // 实际效果展示
                    VStack(alignment: .leading, spacing: .tw_3) {
                        Text("🎯 实际效果:")
                            .font(.textBase())
                            .fontWeight(.semibold)
                            .textColor(.blue600)
                        
                        VStack(spacing: .tw_3) {
                            TextField("邮箱地址", text: $email)
                                .px(.tw_4)
                                .py(.tw_3)
                                .bg(.gray50)
                                .overlay(
                                    RoundedRectangle(cornerRadius: .tw_2)
                                        .stroke(Color.gray300, lineWidth: 1)
                                )
                                .font(.textBase())
                                .textColor(.gray900)
                            
                            SecureField("密码", text: $password)
                                .px(.tw_4)
                                .py(.tw_3)
                                .bg(.gray50)
                                .overlay(
                                    RoundedRectangle(cornerRadius: .tw_2)
                                        .stroke(Color.gray300, lineWidth: 1)
                                )
                                .font(.textBase())
                                .textColor(.gray900)
                        }
                    }
                }
                .p(.tw_6)
                .bg(.white)
                .rounded()
                .shadowSm()
                
                // MARK: - 卡片组件示例
                VStack(alignment: .leading, spacing: .tw_4) {
                    Text("卡片组件对比")
                        .font(.textXl())
                        .fontWeight(.semibold)
                        .textColor(.gray900)
                    
                    // 传统SwiftUI写法
                    VStack(alignment: .leading, spacing: .tw_3) {
                        Text("🔶 传统 SwiftUI:")
                            .font(.textBase())
                            .fontWeight(.semibold)
                            .textColor(.orange)
                        
                        Text("""
                        VStack {
                            Text("卡片标题")
                                .font(.system(size: 18, weight: .semibold))
                            Text("卡片内容...")
                                .foregroundColor(.secondary)
                        }
                        .padding(20)
                        .background(Color.white)
                        .cornerRadius(12)
                        .shadow(radius: 4)
                        """)
                            .font(.system(size: 12, design: .monospaced))
                            .textColor(.gray700)
                            .p(.tw_3)
                            .bg(.gray100)
                            .rounded(.tw_2)
                    }
                    
                    // TailwindCSS写法
                    VStack(alignment: .leading, spacing: .tw_3) {
                        Text("✨ TailwindCSS:")
                            .font(.textBase())
                            .fontWeight(.semibold)
                            .textColor(.green600)
                        
                        Text("""
                        VStack {
                            Text("卡片标题")
                                .font(.textLg())
                                .fontWeight(.semibold)
                            Text("卡片内容...")
                                .textColor(.gray600)
                        }
                        .p(.tw_5)
                        .bg(.white)
                        .rounded(.tw_3)
                        .shadowMd()
                        """)
                            .font(.system(size: 12, design: .monospaced))
                            .textColor(.gray700)
                            .p(.tw_3)
                            .bg(.gray100)
                            .rounded(.tw_2)
                    }
                    
                    // 实际效果展示
                    VStack(alignment: .leading, spacing: .tw_3) {
                        Text("🎯 实际效果:")
                            .font(.textBase())
                            .fontWeight(.semibold)
                            .textColor(.blue600)
                        
                        VStack(spacing: .tw_3) {
                            Text("示例卡片")
                                .font(.textLg())
                                .fontWeight(.semibold)
                                .textColor(.gray900)
                            
                            Text("这是一个使用原子化修饰符创建的卡片示例")
                                .font(.textBase())
                                .textColor(.gray600)
                                .textCenter()
                        }
                        .p(.tw_5)
                        .bg(.white)
                        .rounded(.tw_3)
                        .shadowMd()
                    }
                }
                .p(.tw_6)
                .bg(.white)
                .rounded()
                .shadowSm()
                
                // MARK: - 间距系统演示
                VStack(alignment: .leading, spacing: .tw_4) {
                    Text("间距系统")
                        .font(.textXl())
                        .fontWeight(.semibold)
                        .textColor(.gray900)
                    
                    VStack(alignment: .leading, spacing: .tw_4) {
                        VStack(alignment: .leading, spacing: .tw_2) {
                            Text("🎯 间距值:")
                                .font(.textBase())
                                .fontWeight(.semibold)
                                .textColor(.blue600)
                            
                            Text(".p(.tw_4)   // padding: 16px\n.px(.tw_6)  // horizontal: 24px\n.py(.tw_2)  // vertical: 8px")
                                .font(.system(size: 12, design: .monospaced))
                                .textColor(.gray700)
                                .p(.tw_3)
                                .bg(.gray100)
                                .rounded(.tw_2)
                        }
                        
                        VStack(alignment: .leading, spacing: .tw_2) {
                            Text("🎯 颜色系统:")
                                .font(.textBase())
                                .fontWeight(.semibold)
                                .textColor(.blue600)
                            
                            Text(".bg(.blue600)\n.textColor(.white)\n.textColor(.gray900)")
                                .font(.system(size: 12, design: .monospaced))
                                .textColor(.gray700)
                                .p(.tw_3)
                                .bg(.gray100)
                                .rounded(.tw_2)
                        }
                        
                        VStack(alignment: .leading, spacing: .tw_2) {
                            Text("🎯 链式调用:")
                                .font(.textBase())
                                .fontWeight(.semibold)
                                .textColor(.blue600)
                            
                            Text("Button(\"登录\") { }\n  .px(.tw_6)\n  .py(.tw_3)\n  .bg(.blue600)\n  .textColor(.white)\n  .rounded(.tw_2)\n  .shadowSm()")
                                .font(.system(size: 12, design: .monospaced))
                                .textColor(.gray700)
                                .p(.tw_3)
                                .bg(.gray100)
                                .rounded(.tw_2)
                        }
                    }
                }
                .p(.tw_6)
                .bg(.white)
                .rounded()
                .shadowSm()
                
                // MARK: - 总结对比
                VStack(spacing: .tw_4) {
                    Text("🚀 为什么选择TailwindCSS?")
                        .font(.textXl())
                        .fontWeight(.bold)
                        .textColor(.gray900)
                    
                    VStack(spacing: .tw_3) {
                        HStack(spacing: .tw_3) {
                            Image(systemName: "checkmark.circle.fill")
                                .textColor(.green600)
                            Text("代码更简洁：减少50%的样式代码")
                                .font(.textSm())
                                .textColor(.gray700)
                            Spacer()
                        }
                        
                        HStack(spacing: .tw_3) {
                            Image(systemName: "checkmark.circle.fill")
                                .textColor(.green600)
                            Text("统一设计：一致的间距和颜色系统")
                                .font(.textSm())
                                .textColor(.gray700)
                            Spacer()
                        }
                        
                        HStack(spacing: .tw_3) {
                            Image(systemName: "checkmark.circle.fill")
                                .textColor(.green600)
                            Text("快速开发：原子化修饰符，即写即用")
                                .font(.textSm())
                                .textColor(.gray700)
                            Spacer()
                        }
                        
                        HStack(spacing: .tw_3) {
                            Image(systemName: "checkmark.circle.fill")
                                .textColor(.green600)
                            Text("高复用性：组件样式可完全复用")
                                .font(.textSm())
                                .textColor(.gray700)
                            Spacer()
                        }
                    }
                }
                .p(.tw_6)
                .bg(.blue50)
                .rounded()
            }
            .p(.tw_4)
        }
        .bg(Color(red: 0.95, green: 0.95, blue: 0.97))
        .alert("提示", isPresented: $showAlert) {
            Button("确定", role: .cancel) { }
        } message: {
            Text("这只是一个演示按钮")
        }
    }
}

#Preview {
    TailwindDemoView()
}