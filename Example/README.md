# SwiftUI TailwindCSS Example App

这是一个完整的iOS应用示例，展示了SwiftUI TailwindCSS包的所有功能和用法。

## 🚀 如何运行

1. **打开Xcode项目**
   ```bash
   open Example.xcodeproj
   ```

2. **选择目标设备**
   - 选择iOS模拟器（推荐iPhone 15 Pro）
   - 或连接真实设备

3. **运行项目**
   - 按 `Cmd + R` 或点击运行按钮
   - 应用将在模拟器/设备上启动

## 📱 应用功能

### Tab 1: 基础演示
- **功能展示卡片** - 展示SwiftUI TailwindCSS的核心特性
- **登录表单示例** - 演示输入框和按钮组件
- **按钮样式展示** - 不同样式和尺寸的按钮
- **颜色系统** - TailwindCSS颜色调色板
- **阴影效果** - 不同级别的阴影展示

### Tab 2: TailwindCSS语法
- **语法示例** - 详细的代码示例和说明
- **语法对比** - 传统SwiftUI vs TailwindCSS语法
- **预制组件使用** - TWButton, TWInput, TWCard的实际用法
- **实时交互** - 可以实际操作的组件

## 🎯 主要展示内容

### 1. 间距系统
```swift
.p(.tw_4)   // padding: 16px
.px(.tw_6)  // padding horizontal: 24px  
.py(.tw_2)  // padding vertical: 8px
```

### 2. 颜色系统
```swift
.textColor(.blue600)
.bg(.gray100)
.border(.red500)
```

### 3. 字体系统
```swift
.font(.text2Xl())      // 24px
.font(.textBase())     // 16px
.fontWeight(.tw_bold)
```

### 4. 预制组件
```swift
// 按钮组件
TWButton("登录", style: .primary) {
    // 处理点击
}

// 输入框组件
TWInput("邮箱地址", text: $email)

// 卡片组件
TWCard(padding: .tw_6, shadow: true) {
    VStack {
        Text("卡片内容")
    }
}
```

## 🛠 技术特性

- ✅ **iOS 16+ 支持** - 使用最新的SwiftUI特性
- ✅ **响应式设计** - 适配不同屏幕尺寸
- ✅ **深色模式** - 自动适配系统主题
- ✅ **实时预览** - 支持Xcode预览功能
- ✅ **交互演示** - 可点击的按钮和输入框

## 📖 学习资源

1. **查看源码** - 所有组件的实现都在源码中
2. **对比语法** - 传统SwiftUI vs TailwindCSS语法对比
3. **实际操作** - 在应用中直接体验各种组件
4. **代码示例** - 每个功能都有对应的代码示例

## 🎨 设计理念

这个示例应用展示了SwiftUI TailwindCSS包的核心设计理念：

- **实用优先** - 提供实用的工具类而不是复杂的抽象
- **一致性** - 统一的间距、颜色和字体系统
- **可组合性** - 通过链式调用组合不同的样式
- **开发效率** - 减少重复代码，提高开发速度

## 🔧 自定义和扩展

你可以基于这个示例：

1. **添加新组件** - 参考现有组件的实现方式
2. **扩展颜色系统** - 添加自己的品牌色彩
3. **自定义间距** - 根据设计需求调整间距值
4. **创建主题** - 实现深色/浅色主题切换

开始探索SwiftUI TailwindCSS的强大功能吧！🚀
