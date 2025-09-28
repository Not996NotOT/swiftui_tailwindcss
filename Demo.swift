import SwiftUI

// 这是一个演示文件，展示如何在实际项目中使用 SwiftUI TailwindCSS
// 注意：这个文件不会被编译到包中，仅作为使用示例

struct DemoApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    @State private var email = ""
    @State private var password = ""
    @State private var showAlert = false
    
    var body: some View {
        ScrollView {
            VStack(spacing: .tw_8) {
                
                // MARK: - 头部
                VStack(spacing: .tw_4) {
                    Text("SwiftUI TailwindCSS")
                        .font(.text3Xl())
                        .fontWeight(.bold)
                        .textColor(.gray900)
                    
                    Text("让 SwiftUI 开发更简单")
                        .font(.textLg())
                        .textColor(.gray600)
                        .fontWeight(.medium)
                }
                .p(.tw_6)
                .bg(.blue50)
                .rounded()
                
                // MARK: - 功能展示卡片
                LazyVGrid(columns: [
                    GridItem(.flexible()),
                    GridItem(.flexible())
                ], spacing: .tw_4) {
                    
                    // 颜色卡片
                    TWCard {
                        VStack(spacing: .tw_3) {
                            Image(systemName: "paintpalette.fill")
                                .font(.text2Xl())
                                .textColor(.purple600)
                            
                            Text("丰富颜色")
                                .font(.textLg())
                                .fontWeight(.semibold)
                            
                            Text("完整的 TailwindCSS 颜色系统")
                                .font(.textSm())
                                .textColor(.gray600)
                                .multilineTextAlignment(.center)
                        }
                    }
                    
                    // 组件卡片
                    TWCard {
                        VStack(spacing: .tw_3) {
                            Image(systemName: "cube.box.fill")
                                .font(.text2Xl())
                                .textColor(.green600)
                            
                            Text("预制组件")
                                .font(.textLg())
                                .fontWeight(.semibold)
                            
                            Text("开箱即用的 UI 组件")
                                .font(.textSm())
                                .textColor(.gray600)
                                .multilineTextAlignment(.center)
                        }
                    }
                    
                    // 间距卡片
                    TWCard {
                        VStack(spacing: .tw_3) {
                            Image(systemName: "ruler.fill")
                                .font(.text2Xl())
                                .textColor(.blue600)
                            
                            Text("统一间距")
                                .font(.textLg())
                                .fontWeight(.semibold)
                            
                            Text("基于 4px 的间距系统")
                                .font(.textSm())
                                .textColor(.gray600)
                                .multilineTextAlignment(.center)
                        }
                    }
                    
                    // 样式卡片
                    TWCard {
                        VStack(spacing: .tw_3) {
                            Image(systemName: "wand.and.stars")
                                .font(.text2Xl())
                                .textColor(.yellow600)
                            
                            Text("链式语法")
                                .font(.textLg())
                                .fontWeight(.semibold)
                            
                            Text("优雅的修饰符调用")
                                .font(.textSm())
                                .textColor(.gray600)
                                .multilineTextAlignment(.center)
                        }
                    }
                }
                
                // MARK: - 登录表单示例
                TWCard(padding: .tw_6) {
                    VStack(alignment: .leading, spacing: .tw_4) {
                        Text("登录示例")
                            .font(.textXl())
                            .fontWeight(.semibold)
                            .textColor(.gray900)
                        
                        VStack(spacing: .tw_3) {
                            TWInput("邮箱地址", text: $email)
                            TWInput("密码", text: $password, isSecure: true)
                        }
                        
                        HStack(spacing: .tw_3) {
                            TWButton("登录", style: .primary) {
                                showAlert = true
                            }
                            .wFull()
                            
                            TWButton("注册", style: .outline) {
                                showAlert = true
                            }
                            .wFull()
                        }
                        
                        Text("忘记密码？")
                            .font(.textSm())
                            .textColor(.blue600)
                            .fontWeight(.medium)
                            .justifyCenter()
                    }
                }
                
                // MARK: - 按钮样式展示
                TWCard(padding: .tw_6) {
                    VStack(alignment: .leading, spacing: .tw_4) {
                        Text("按钮样式")
                            .font(.textXl())
                            .fontWeight(.semibold)
                        
                        VStack(spacing: .tw_3) {
                            HStack(spacing: .tw_3) {
                                TWButton("Primary", style: .primary, size: .small) { }
                                TWButton("Secondary", style: .secondary, size: .small) { }
                                TWButton("Outline", style: .outline, size: .small) { }
                            }
                            
                            HStack(spacing: .tw_3) {
                                TWButton("Medium", style: .primary, size: .medium) { }
                                TWButton("Large", style: .primary, size: .large) { }
                            }
                            
                            TWButton("Danger", style: .danger) { }
                                .wFull()
                        }
                    }
                }
                
                // MARK: - 颜色展示
                TWCard(padding: .tw_6) {
                    VStack(alignment: .leading, spacing: .tw_4) {
                        Text("颜色系统")
                            .font(.textXl())
                            .fontWeight(.semibold)
                        
                        VStack(spacing: .tw_3) {
                            // 蓝色系
                            HStack(spacing: .tw_2) {
                                ForEach([Color.blue100, .blue300, .blue500, .blue700, .blue900], id: \.self) { color in
                                    Rectangle()
                                        .fill(color)
                                        .w(.tw_12)
                                        .h(.tw_12)
                                        .rounded()
                                }
                            }
                            
                            // 绿色系
                            HStack(spacing: .tw_2) {
                                ForEach([Color.green100, .green300, .green500, .green700, .green900], id: \.self) { color in
                                    Rectangle()
                                        .fill(color)
                                        .w(.tw_12)
                                        .h(.tw_12)
                                        .rounded()
                                }
                            }
                            
                            // 红色系
                            HStack(spacing: .tw_2) {
                                ForEach([Color.red100, .red300, .red500, .red700, .red900], id: \.self) { color in
                                    Rectangle()
                                        .fill(color)
                                        .w(.tw_12)
                                        .h(.tw_12)
                                        .rounded()
                                }
                            }
                        }
                    }
                }
                
                // MARK: - 阴影展示
                TWCard(padding: .tw_6) {
                    VStack(alignment: .leading, spacing: .tw_4) {
                        Text("阴影效果")
                            .font(.textXl())
                            .fontWeight(.semibold)
                        
                        HStack(spacing: .tw_4) {
                            VStack {
                                Rectangle()
                                    .fill(.white)
                                    .w(.tw_16)
                                    .h(.tw_16)
                                    .shadowSm()
                                    .rounded()
                                
                                Text("Small")
                                    .font(.textSm())
                                    .textColor(.gray600)
                            }
                            
                            VStack {
                                Rectangle()
                                    .fill(.white)
                                    .w(.tw_16)
                                    .h(.tw_16)
                                    .shadowMd()
                                    .rounded()
                                
                                Text("Medium")
                                    .font(.textSm())
                                    .textColor(.gray600)
                            }
                            
                            VStack {
                                Rectangle()
                                    .fill(.white)
                                    .w(.tw_16)
                                    .h(.tw_16)
                                    .shadowLg()
                                    .rounded()
                                
                                Text("Large")
                                    .font(.textSm())
                                    .textColor(.gray600)
                            }
                        }
                        .justifyCenter()
                    }
                }
                
            }
            .p(.tw_4)
        }
        .bg(.gray50)
        .alert("提示", isPresented: $showAlert) {
            Button("确定") { }
        } message: {
            Text("这只是一个演示，按钮功能正常！")
        }
    }
}

// MARK: - 预览
#if DEBUG
struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
#endif
