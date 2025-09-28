import SwiftUI

// MARK: - Example Usage of SwiftUI TailwindCSS
public struct TailwindExamples: View {
    @State private var email = ""
    @State private var password = ""
    
    public init() {}
    
    public var body: some View {
        ScrollView {
            VStack(spacing: .tw_8) {
                
                // MARK: - Typography Examples
                VStack(alignment: .leading, spacing: .tw_4) {
                    Text("Typography Examples")
                        .font(.text2Xl())
                        .fontWeight(.bold)
                        .textColor(.gray900)
                    
                    Text("Extra Small Text")
                        .font(.textXs())
                        .textColor(.gray600)
                    
                    Text("Small Text")
                        .font(.textSm())
                        .textColor(.gray700)
                    
                    Text("Base Text")
                        .font(.textBase())
                        .textColor(.gray800)
                    
                    Text("Large Text")
                        .font(.textLg())
                        .textColor(.gray900)
                    
                    Text("Extra Large Text")
                        .font(.textXl())
                        .fontWeight(.semibold)
                        .textColor(.blue600)
                }
                .p(.tw_6)
                .bg(.gray50)
                .rounded()
                
                // MARK: - Color Examples
                VStack(alignment: .leading, spacing: .tw_4) {
                    Text("Color Palette")
                        .font(.textLg())
                        .fontWeight(.semibold)
                    
                    HStack(spacing: .tw_2) {
                        ForEach([Color.blue500, .green500, .red500, .yellow500, .purple500], id: \.self) { color in
                            Rectangle()
                                .fill(color)
                                .w(.tw_16)
                                .h(.tw_16)
                                .rounded()
                        }
                    }
                    
                    HStack(spacing: .tw_2) {
                        ForEach([Color.gray200, .gray400, .gray600, .gray800], id: \.self) { color in
                            Rectangle()
                                .fill(color)
                                .w(.tw_16)
                                .h(.tw_16)
                                .rounded()
                        }
                    }
                }
                .p(.tw_6)
                .bg(.white)
                .shadowMd()
                .rounded()
                
                // MARK: - Button Examples
                VStack(alignment: .leading, spacing: .tw_4) {
                    Text("Button Styles")
                        .font(.textLg())
                        .fontWeight(.semibold)
                    
                    VStack(spacing: .tw_3) {
                        HStack(spacing: .tw_3) {
                            TWButton("Primary", style: .primary) {
                                print("Primary button tapped")
                            }
                            
                            TWButton("Secondary", style: .secondary) {
                                print("Secondary button tapped")
                            }
                        }
                        
                        HStack(spacing: .tw_3) {
                            TWButton("Outline", style: .outline) {
                                print("Outline button tapped")
                            }
                            
                            TWButton("Danger", style: .danger) {
                                print("Danger button tapped")
                            }
                        }
                        
                        // Different sizes
                        HStack(spacing: .tw_3) {
                            TWButton("Small", size: .small) {
                                print("Small button tapped")
                            }
                            
                            TWButton("Medium", size: .medium) {
                                print("Medium button tapped")
                            }
                            
                            TWButton("Large", size: .large) {
                                print("Large button tapped")
                            }
                        }
                    }
                }
                .p(.tw_6)
                .bg(.white)
                .shadowMd()
                .rounded()
                
                // MARK: - Form Examples
                TWCard {
                    VStack(alignment: .leading, spacing: .tw_4) {
                        Text("Login Form")
                            .font(.textLg())
                            .fontWeight(.semibold)
                        
                        VStack(spacing: .tw_3) {
                            TWInput("Email address", text: $email)
                            TWInput("Password", text: $password, isSecure: true)
                        }
                        
                        TWButton("Sign In", style: .primary) {
                            print("Sign in with email: \(email)")
                        }
                        .wFull()
                        
                        Text("Don't have an account?")
                            .font(.textSm())
                            .textColor(.gray600)
                            .justifyCenter()
                    }
                }
                
                // MARK: - Layout Examples
                VStack(alignment: .leading, spacing: .tw_4) {
                    Text("Layout & Spacing")
                        .font(.textLg())
                        .fontWeight(.semibold)
                    
                    // Padding examples
                    HStack(spacing: .tw_4) {
                        Text("p-2")
                            .p(.tw_2)
                            .bg(.blue100)
                            .textColor(.blue800)
                            .rounded()
                        
                        Text("p-4")
                            .p(.tw_4)
                            .bg(.green100)
                            .textColor(.green800)
                            .rounded()
                        
                        Text("p-6")
                            .p(.tw_6)
                            .bg(.purple100)
                            .textColor(.purple800)
                            .rounded()
                    }
                    
                    // Border examples
                    HStack(spacing: .tw_4) {
                        Text("Border")
                            .p(.tw_3)
                            .border(.gray300)
                            .rounded()
                        
                        Text("Border Blue")
                            .p(.tw_3)
                            .border(.blue500, width: 2)
                            .rounded()
                        
                        Text("Border Red")
                            .p(.tw_3)
                            .border(.red500, width: 2)
                            .roundedLg()
                    }
                }
                .p(.tw_6)
                .bg(.gray50)
                .rounded()
                
                // MARK: - Shadow Examples
                VStack(alignment: .leading, spacing: .tw_4) {
                    Text("Shadow Effects")
                        .font(.textLg())
                        .fontWeight(.semibold)
                    
                    HStack(spacing: .tw_4) {
                        Text("Small")
                            .p(.tw_4)
                            .bg(.white)
                            .shadowSm()
                            .rounded()
                        
                        Text("Medium")
                            .p(.tw_4)
                            .bg(.white)
                            .shadowMd()
                            .rounded()
                        
                        Text("Large")
                            .p(.tw_4)
                            .bg(.white)
                            .shadowLg()
                            .rounded()
                    }
                }
                .p(.tw_6)
                .bg(.gray50)
                .rounded()
            }
            .p(.tw_4)
        }
        .bg(.gray100)
    }
}

// MARK: - Preview
#if DEBUG
struct TailwindExamples_Previews: PreviewProvider {
    static var previews: some View {
        TailwindExamples()
    }
}
#endif
