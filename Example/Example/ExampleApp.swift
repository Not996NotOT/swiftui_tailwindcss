//
//  ExampleApp.swift
//  Example
//
//  Created by zhangxing on 2025/9/28.
//

import SwiftUI

@main
struct ExampleApp: App {
    var body: some Scene {
        WindowGroup {
            TabView {
                ContentView()
                    .tabItem {
                        Image(systemName: "house.fill")
                        Text("快速开始")
                    }
                
                AtomicDemoView()
                    .tabItem {
                        Image(systemName: "atom")
                        Text("原子化语法")
                    }
                
                DemoMainView()
                    .tabItem {
                        Image(systemName: "square.grid.2x2.fill")
                        Text("组件演示")
                    }
                
                AccordionView()
                    .tabItem {
                        Image(systemName: "list.bullet.rectangle")
                        Text("Accordion")
                    }
            }
        }
    }
}
