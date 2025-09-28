import SwiftUI

// MARK: - Tailwind-style Button Component
public struct TWButton: View {
    let title: String
    let action: () -> Void
    var style: ButtonStyle = .primary
    var size: ButtonSize = .medium
    
    public enum ButtonStyle {
        case primary, secondary, outline, ghost, danger
    }
    
    public enum ButtonSize {
        case small, medium, large
    }
    
    public init(_ title: String, style: ButtonStyle = .primary, size: ButtonSize = .medium, action: @escaping () -> Void) {
        self.title = title
        self.style = style
        self.size = size
        self.action = action
    }
    
    public var body: some View {
        Button(action: action) {
            Text(title)
                .font(fontSize)
                .fontWeight(.medium)
                .foregroundColor(textColor)
                .padding(.horizontal, horizontalPadding)
                .padding(.vertical, verticalPadding)
                .background(backgroundColor)
                .cornerRadius(cornerRadius)
                .overlay(
                    RoundedRectangle(cornerRadius: cornerRadius)
                        .stroke(borderColor, lineWidth: borderWidth)
                )
        }
        .buttonStyle(PlainButtonStyle())
    }
    
    private var fontSize: Font {
        switch size {
        case .small: return .textSm()
        case .medium: return .textBase()
        case .large: return .textLg()
        }
    }
    
    private var horizontalPadding: CGFloat {
        switch size {
        case .small: return .tw_3
        case .medium: return .tw_4
        case .large: return .tw_6
        }
    }
    
    private var verticalPadding: CGFloat {
        switch size {
        case .small: return .tw_2
        case .medium: return .tw_2
        case .large: return .tw_3
        }
    }
    
    private var cornerRadius: CGFloat {
        switch size {
        case .small: return 4
        case .medium: return 6
        case .large: return 8
        }
    }
    
    private var textColor: Color {
        switch style {
        case .primary: return .white
        case .secondary: return .white
        case .outline: return .blue600
        case .ghost: return .blue600
        case .danger: return .white
        }
    }
    
    private var backgroundColor: Color {
        switch style {
        case .primary: return .blue600
        case .secondary: return .gray600
        case .outline: return .clear
        case .ghost: return .clear
        case .danger: return .red600
        }
    }
    
    private var borderColor: Color {
        switch style {
        case .primary: return .clear
        case .secondary: return .clear
        case .outline: return .blue600
        case .ghost: return .clear
        case .danger: return .clear
        }
    }
    
    private var borderWidth: CGFloat {
        switch style {
        case .outline: return 1
        default: return 0
        }
    }
}

// MARK: - Tailwind-style Card Component
public struct TWCard<Content: View>: View {
    let content: Content
    var padding: CGFloat = .tw_6
    var shadow: Bool = true
    
    public init(padding: CGFloat = .tw_6, shadow: Bool = true, @ViewBuilder content: () -> Content) {
        self.content = content()
        self.padding = padding
        self.shadow = shadow
    }
    
    public var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            content
        }
        .padding(padding)
        .background(Color.white)
        .cornerRadius(8)
        .conditionalModifier(shadow) { view in
            view.shadowMd()
        }
    }
}

// MARK: - Tailwind-style Input Component
public struct TWInput: View {
    @Binding var text: String
    let placeholder: String
    var isSecure: Bool = false
    
    public init(_ placeholder: String, text: Binding<String>, isSecure: Bool = false) {
        self.placeholder = placeholder
        self._text = text
        self.isSecure = isSecure
    }
    
    public var body: some View {
        Group {
            if isSecure {
                SecureField(placeholder, text: $text)
            } else {
                TextField(placeholder, text: $text)
            }
        }
        .padding(.horizontal, .tw_3)
        .padding(.vertical, .tw_2)
        .background(Color.white)
        .border(.gray300)
        .cornerRadius(6)
        .font(.textBase())
    }
}

// MARK: - Helper Extension for Conditional Modifiers
private extension View {
    @ViewBuilder
    func conditionalModifier<T: View>(_ condition: Bool, modifier: (Self) -> T) -> some View {
        if condition {
            modifier(self)
        } else {
            self
        }
    }
}
