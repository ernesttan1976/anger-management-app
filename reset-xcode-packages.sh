#!/bin/bash
# Script to reset Xcode package caches for this project

echo "Resetting Xcode package caches..."

# Remove DerivedData for this project
rm -rf ~/Library/Developer/Xcode/DerivedData/anger-management-app-*

# Clean Swift Package Manager cache
cd "$(dirname "$0")"
swift package clean
swift package reset

# Resolve packages
swift package resolve

echo "✓ Done! Please close and reopen Xcode, then:"
echo "  1. File > Packages > Reset Package Caches"
echo "  2. File > Packages > Resolve Package Versions"
echo "  3. Product > Clean Build Folder (Shift+Cmd+K)"
