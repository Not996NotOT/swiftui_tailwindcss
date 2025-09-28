#!/bin/bash

# Navigate to project directory
cd /Users/zhangxing/Package/swiftui_tailwindcss

# Initialize git repository (if not already initialized)
git init

# Add all files to staging
git add .

# Create initial commit
git commit -m "🎉 Initial release of SwiftUI TailwindCSS

- Complete atomic utility system with TailwindCSS-like modifiers
- 13+ component examples with side-by-side comparisons
- Full color system (50-900 shades) and 4px-based spacing
- Chainable modifiers for clean, readable code
- Cross-platform support (iOS 16+, macOS 13+)
- Zero dependencies, compile-time optimization"

# Add remote origin
git remote add origin https://github.com/Not996NotOT/swiftui_tailwindcss.git

# Create main branch and push
git branch -M main
git push -u origin main

echo "✅ Repository successfully pushed to GitHub!"
