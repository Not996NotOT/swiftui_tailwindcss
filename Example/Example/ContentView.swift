//
//  ContentView.swift
//  Example
//
//  Created by zhangxing on 2025/9/28.
//  快速开始页面 - 展示TailwindCSS原子化语法的强大功能
//

import SwiftUI

struct ContentView: View {
    @State private var email = ""
    @State private var password = ""
    @State private var showAlert = false
    
    var body: some View {
        ScrollView(.vertical, showsIndicators: true) {
            VStack(spacing: .tw_8) {
                
                // MARK: - 头部标题
                VStack(spacing: .tw_4) {
                    Text("SwiftUI TailwindCSS")
                        .font(.text3Xl())
                        .fontWeight(.bold)
                        .textColor(.gray900)
                    
                    Text("让 SwiftUI 开发更简单")
                        .font(.textLg())
                        .fontWeight(.medium)
                        .textColor(.gray600)
                    
                    Text("使用原子化的实用类，快速构建现代化的用户界面")
                        .font(.textBase())
                        .textColor(.gray500)
                        .textCenter()
                }
                .p(.tw_6)
                .bg(.blue50)
                .rounded()
                
                // MARK: - 功能特性卡片
                LazyVGrid(columns: [
                    GridItem(.flexible()),
                    GridItem(.flexible())
                ], spacing: .tw_4) {
                    
                    // 颜色系统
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
                            
                            Text("完整的 TailwindCSS 颜色系统")
                                .font(.textSm())
                                .textColor(.gray600)
                        }
                    }
                    .p(.tw_6)
                    .bg(.white)
                    .rounded()
                    .shadowSm()
                    
                    // 原子化组件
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
                            
                            Text("可组合的实用类")
                                .font(.textSm())
                                .textColor(.gray600)
                        }
                    }
                    .p(.tw_6)
                    .bg(.white)
                    .rounded()
                    .shadowSm()
                    
                    // 间距系统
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
                            
                            Text("基于 4px 的间距系统")
                                .font(.textSm())
                                .textColor(.gray600)
                        }
                    }
                    .p(.tw_6)
                    .bg(.white)
                    .rounded()
                    .shadowSm()
                    
                    // 链式调用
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
                            
                            Text("优雅的修饰符调用")
                                .font(.textSm())
                                .textColor(.gray600)
                        }
                    }
                    .p(.tw_6)
                    .bg(.white)
                    .rounded()
                    .shadowSm()
                }
                
                // MARK: - 登录表单示例
                VStack(alignment: .leading, spacing: .tw_4) {
                    Text("登录表单示例")
                        .font(.textXl())
                        .fontWeight(.semibold)
                        .textColor(.gray900)
                    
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
                    
                    HStack(spacing: .tw_3) {
                        Button("登录") {
                            showAlert = true
                        }
                        .px(.tw_6)
                        .py(.tw_3)
                        .bg(.blue600)
                        .textColor(.white)
                        .font(.textBase())
                        .fontWeight(.medium)
                        .rounded(.tw_2)
                        .shadowSm()
                        .wFull()
                        
                        Button("注册") {
                            showAlert = true
                        }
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
                        .wFull()
                    }
                    
                    Button("忘记密码？") {
                        showAlert = true
                    }
                    .font(.textSm())
                    .textColor(.blue600)
                    .fontWeight(.medium)
                    .wFull()
                    .textCenter()
                }
                .p(.tw_6)
                .bg(.white)
                .rounded()
                .shadowSm()
                
                // MARK: - 按钮样式展示
                VStack(alignment: .leading, spacing: .tw_4) {
                    Text("按钮样式展示")
                        .font(.textXl())
                        .fontWeight(.semibold)
                        .textColor(.gray900)
                    
                    VStack(spacing: .tw_4) {
                        // 不同样式的按钮
                        HStack(spacing: .tw_3) {
                            Button("Primary") { }
                                .px(.tw_4)
                                .py(.tw_2)
                                .bg(.blue600)
                                .textColor(.white)
                                .font(.textSm())
                                .fontWeight(.medium)
                                .rounded(.tw_2)
                                .shadowSm()
                            
                            Button("Secondary") { }
                                .px(.tw_4)
                                .py(.tw_2)
                                .bg(.gray600)
                                .textColor(.white)
                                .font(.textSm())
                                .fontWeight(.medium)
                                .rounded(.tw_2)
                            
                            Button("Outline") { }
                                .px(.tw_4)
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
                        
                        // 不同尺寸的按钮
                        VStack(spacing: .tw_3) {
                            Button("Large Button") { }
                                .px(.tw_8)
                                .py(.tw_4)
                                .bg(.blue600)
                                .textColor(.white)
                                .font(.textLg())
                                .fontWeight(.medium)
                                .rounded(.tw_2)
                                .shadowMd()
                                .wFull()
                            
                            Button("Danger Button") { }
                                .px(.tw_6)
                                .py(.tw_3)
                                .bg(.red600)
                                .textColor(.white)
                                .font(.textBase())
                                .fontWeight(.medium)
                                .rounded(.tw_2)
                                .wFull()
                        }
                    }
                }
                .p(.tw_6)
                .bg(.white)
                .rounded()
                .shadowSm()
                
                // MARK: - TailwindCSS语法展示
                VStack(alignment: .leading, spacing: .tw_4) {
                    Text("TailwindCSS 语法演示")
                        .font(.textXl())
                        .fontWeight(.semibold)
                        .textColor(.gray900)
                    
                    VStack(alignment: .leading, spacing: .tw_4) {
                        // 间距系统
                        VStack(alignment: .leading, spacing: .tw_2) {
                            Text("间距系统:")
                                .font(.textBase())
                                .fontWeight(.medium)
                                .textColor(.gray800)
                            
                            Text(".p(.tw_4)   // padding: 16px\n.px(.tw_6)  // horizontal: 24px\n.py(.tw_2)  // vertical: 8px")
                                .font(.system(size: 12, design: .monospaced))
                                .textColor(.gray600)
                                .p(.tw_3)
                                .bg(.gray100)
                                .rounded(.tw_1)
                        }
                        
                        // 颜色系统
                        VStack(alignment: .leading, spacing: .tw_2) {
                            Text("颜色系统:")
                                .font(.textBase())
                                .fontWeight(.medium)
                                .textColor(.gray800)
                            
                            Text(".bg(.blue600)\n.textColor(.white)\n.textColor(.gray900)")
                                .font(.system(size: 12, design: .monospaced))
                                .textColor(.gray600)
                                .p(.tw_3)
                                .bg(.gray100)
                                .rounded(.tw_1)
                        }
                        
                        // 组合示例
                        VStack(alignment: .leading, spacing: .tw_2) {
                            Text("链式调用:")
                                .font(.textBase())
                                .fontWeight(.medium)
                                .textColor(.gray800)
                            
                            Text("Button(\"登录\") { }\n  .px(.tw_6)\n  .py(.tw_3)\n  .bg(.blue600)\n  .textColor(.white)\n  .rounded(.tw_2)\n  .shadowSm()")
                                .font(.system(size: 12, design: .monospaced))
                                .textColor(.gray600)
                                .p(.tw_3)
                                .bg(.gray100)
                                .rounded(.tw_1)
                        }
                    }
                }
                .p(.tw_6)
                .bg(.white)
                .rounded()
                .shadowSm()
                
                // MARK: - 导航提示
                VStack(spacing: .tw_4) {
                    Text("🚀 探索更多")
                        .font(.textXl())
                        .fontWeight(.bold)
                        .textColor(.gray900)
                    
                    Text("点击底部标签页查看更多示例：")
                        .font(.textBase())
                        .textColor(.gray600)
                        .textCenter()
                    
                    VStack(spacing: .tw_3) {
                        HStack(spacing: .tw_3) {
                            Image(systemName: "atom")
                                .textColor(.blue600)
                            Text("原子化语法 - 查看详细的语法对比")
                                .font(.textSm())
                                .textColor(.gray700)
                            Spacer()
                        }
                        
                        HStack(spacing: .tw_3) {
                            Image(systemName: "square.grid.2x2.fill")
                                .textColor(.green600)
                            Text("组件演示 - 浏览所有可用组件")
                                .font(.textSm())
                                .textColor(.gray700)
                            Spacer()
                        }
                        
                        HStack(spacing: .tw_3) {
                            Image(systemName: "list.bullet.rectangle")
                                .textColor(.purple600)
                            Text("Accordion - 手风琴组件示例")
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
    ContentView()
}