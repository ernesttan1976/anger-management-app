#!/bin/bash
# Fix Xcode scheme and run the app

set -e

cd "$(dirname "$0")"

echo "🔧 Fixing Xcode configuration..."

# Clean everything
echo "Cleaning build artifacts..."
rm -rf .build
rm -rf DerivedData
swift package clean
xcodebuild clean -scheme AngerManagementApp 2>/dev/null || true

# Reset package resolution
echo "Resolving packages..."
swift package resolve

# Boot simulator
echo "📱 Booting iPhone 16e simulator..."
xcrun simctl boot "iPhone 16e" 2>/dev/null || echo "Simulator already booted"
open -a Simulator
sleep 2

echo ""
echo "✅ Setup complete!"
echo ""
echo "📝 IMPORTANT: To run the app in Xcode:"
echo ""
echo "1. Close Xcode completely if it's open"
echo "2. Open Package.swift: open Package.swift"
echo "3. Wait for Xcode to finish loading (watch the progress bar)"
echo "4. In the scheme selector (top toolbar), select 'AngerManagementApp'"
echo "5. In the destination selector (next to scheme), select 'iPhone 16e'"
echo "6. Press ⌘ + R (Command + R) to run"
echo ""
echo "If the Run button is disabled:"
echo "- Go to Product > Scheme > Edit Scheme"
echo "- Select 'Run' on the left"
echo "- Under 'Executable', select 'AngerManagementApp'"
echo "- Click 'Close'"
echo "- Try running again"
echo ""
