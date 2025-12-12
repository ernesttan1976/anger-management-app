#!/bin/bash
# Script to build and run the iOS app on iPhone 16e simulator

set -e

echo "🚀 Building and running Anger Management App on iPhone 16e (iOS 26)..."

# Navigate to project directory
cd "$(dirname "$0")"

# Boot the simulator if not already running
echo "📱 Booting iPhone 16e simulator..."
xcrun simctl boot "iPhone 16e" 2>/dev/null || echo "Simulator already booted or booting..."

# Open Simulator app
open -a Simulator

# Wait a moment for simulator to be ready
sleep 3

# Build the project
echo "🔨 Building project..."
xcodebuild -scheme AngerManagementApp \
  -destination 'platform=iOS Simulator,name=iPhone 16e,OS=26.0' \
  -derivedDataPath ./DerivedData \
  clean build

echo ""
echo "✅ Build successful!"
echo ""
echo "📝 To run the app:"
echo "   1. Open Package.swift in Xcode (if not already open)"
echo "   2. Select 'AngerManagementApp' scheme in the toolbar"
echo "   3. Select 'iPhone 16e' as the destination"
echo "   4. Press ⌘ + R (Command + R) or click the Run button"
echo ""
echo "   Or use Xcode's Product menu → Run"
echo ""
