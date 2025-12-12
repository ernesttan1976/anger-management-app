#!/bin/bash
# Create an Xcode app project that uses the Swift Package

cd "$(dirname "$0")"

echo "Creating Xcode app project..."

# Create App directory
mkdir -p App
cd App

# Create a simple Xcode project using xcodegen or manual creation
# For now, let's create it manually with a basic structure

cat > main.swift << 'MAINEOF'
import AngerManagementApp

// This file just imports the package - the @main in AngerManagementApp.swift will be used
MAINEOF

echo "App directory created. Now you need to:"
echo "1. Open Xcode"
echo "2. File > New > Project > iOS > App"
echo "3. Name it 'AngerManagementApp'"
echo "4. Add this package as a dependency: File > Add Package Dependencies"
echo "5. Select 'Add Local...' and choose this directory"
echo "6. Import AngerManagementApp in your App file"

