# Build and Run Instructions

This document provides detailed instructions for building and running the Anger Management App on both iOS and Android platforms.

## Prerequisites

### For iOS Development
- **macOS** (required for iOS development)
- **Xcode 15.0 or later** (download from Mac App Store)
- **iOS 17.0+ SDK** (included with Xcode)
- **Apple Developer Account** (free account works for simulator, paid account required for physical devices)
- **Swift 5.9 or later** (included with Xcode)

### For Android Development
- **macOS, Linux, or Windows**
- **Java Development Kit (JDK) 17 or later**
  - macOS: `brew install openjdk@17` or download from [Oracle](https://www.oracle.com/java/technologies/downloads/)
  - Linux: `sudo apt-get install openjdk-17-jdk` (Ubuntu/Debian)
  - Windows: Download from [Oracle](https://www.oracle.com/java/technologies/downloads/)
- **Android Studio** (latest version recommended)
  - Download from [developer.android.com/studio](https://developer.android.com/studio)
- **Android SDK** (installed via Android Studio)
  - Android SDK Platform 34 or later
  - Android SDK Build-Tools
  - Android SDK Command-line Tools
- **Gradle 8.0 or later** (usually bundled with Android Studio)
- **Skip Framework** (automatically handled via Swift Package Manager)

## Initial Setup

### 1. Clone and Navigate to Project
```bash
cd /Users/ernest/raid/anger-management-app
```

### 2. Resolve Swift Package Dependencies
```bash
swift package resolve
```

This will download:
- Skip framework (v0.10.11)
- OpenAI Swift SDK (v0.4.7)
- Required dependencies

### 3. Configure API Keys (Optional)
Before running the app, you may want to configure API keys for AI features:
- OpenAI API key
- Anthropic/Claude API key (if used)

These can be configured in the app's Settings view after first launch, or you can set them programmatically.

---

## Building and Running on iOS

### Method 1: Using Xcode (Recommended)

1. **Open the Project in Xcode**
   ```bash
   open Package.swift
   ```
   Or manually:
   - Launch Xcode
   - File → Open → Select `Package.swift` in the project root

2. **Wait for Package Resolution**
   - Xcode will automatically resolve Swift Package Manager dependencies
   - This may take a few minutes on first open
   - Check status in the Navigator panel

3. **Select a Target**
   - In the scheme selector (top toolbar), choose:
     - **AngerManagementApp** (iOS)

4. **Select a Simulator or Device**
   - Click the device selector next to the scheme
   - Choose from available simulators (e.g., "iPhone 15 Pro", "iPhone 15")
   - Or select a connected physical device (requires Apple Developer account)

5. **Build and Run**
   - Press `⌘ + R` (Command + R) or click the Play button
   - First build may take 5-10 minutes as it compiles dependencies
   - The app will launch in the simulator or on your device

### Method 2: Using Command Line

**Quick Run Script (Recommended):**
```bash
./run-ios.sh
```
This script will:
- Boot the iPhone 16e simulator
- Build the project
- Provide instructions for running in Xcode

**Manual Build Steps:**

1. **Boot the simulator:**
   ```bash
   xcrun simctl boot "iPhone 16e" 2>/dev/null || true
   open -a Simulator
   ```

2. **Build for iPhone 16e with iOS 26 SDK:**
   ```bash
   xcodebuild -scheme AngerManagementApp -destination 'platform=iOS Simulator,name=iPhone 16e,OS=26.0' build
   ```

3. **Run in Xcode:**
   - Open `Package.swift` in Xcode: `open Package.swift`
   - Select "AngerManagementApp" scheme
   - Select "iPhone 16e" as destination
   - Press `⌘ + R` to run

   **Note:** Swift Package Manager libraries need to be run through Xcode's GUI. The command line build compiles the code, but Xcode creates the app wrapper needed to launch it.

   **For other simulators:**
   ```bash
   xcodebuild -scheme AngerManagementApp -destination 'platform=iOS Simulator,name=iPhone 15 Pro' build
   ```

   **To list available simulators:**
   ```bash
   xcrun simctl list devices available
   ```
   
   **To find the exact device identifier for iPhone 16e with iOS 26:**
   ```bash
   xcrun simctl list devices | grep -A 2 "iPhone 16e"
   ```

### Troubleshooting iOS Build Issues

**Issue: Package resolution fails**
```bash
# Reset package caches
./reset-xcode-packages.sh

# Or manually:
swift package clean
swift package reset
swift package resolve
```

**Issue: Build errors related to Skip**
- Ensure you're using Skip 0.10.11 or compatible version
- Check that `skip.yml` exists in `Sources/AngerManagementApp/Skip/`

**Issue: "No such module" errors**
- Clean build folder: `⌘ + Shift + K` in Xcode
- Reset package caches: File → Packages → Reset Package Caches
- Restart Xcode

---

## Building and Running on Android

### Prerequisites Check

1. **Verify Java Installation**
   ```bash
   java -version
   # Should show Java 17 or later
   ```

2. **Set JAVA_HOME** (if not set)
   ```bash
   # macOS (if installed via Homebrew)
   export JAVA_HOME=$(/usr/libexec/java_home -v 17)
   
   # Add to ~/.zshrc or ~/.bash_profile for persistence
   echo 'export JAVA_HOME=$(/usr/libexec/java_home -v 17)' >> ~/.zshrc
   ```

3. **Verify Android SDK**
   ```bash
   # Check if ANDROID_HOME is set
   echo $ANDROID_HOME
   
   # If not set, add to your shell profile:
   # macOS/Linux
   export ANDROID_HOME=$HOME/Library/Android/sdk  # macOS
   # OR
   export ANDROID_HOME=$HOME/Android/Sdk  # Linux
   
   export PATH=$PATH:$ANDROID_HOME/tools
   export PATH=$PATH:$ANDROID_HOME/platform-tools
   ```

### Building Android App with Skip

Skip automatically transpiles your Swift code to Kotlin during the build process. The Android project is generated in the `.build` directory.

1. **Generate Android Project**
   ```bash
   # This will trigger Skip to transpile Swift to Kotlin
   swift build
   ```

   The Android project will be generated at:
   ```
   .build/plugins/outputs/anger-management-app/AngerManagementApp/destination/skipstone/AngerManagementApp/
   ```

2. **Open Android Project in Android Studio**

   **Option A: Import the generated project**
   - Launch Android Studio
   - File → Open
   - Navigate to:
     ```
     .build/plugins/outputs/anger-management-app/AngerManagementApp/destination/skipstone/AngerManagementApp/
     ```
   - Click "Open"
   - Wait for Gradle sync to complete

   **Option B: Use Gradle from command line**
   ```bash
   cd .build/plugins/outputs/anger-management-app/AngerManagementApp/destination/skipstone/AngerManagementApp/
   ./gradlew build
   ```

3. **Build APK or AAB**

   **Debug APK:**
   ```bash
   cd .build/plugins/outputs/anger-management-app/AngerManagementApp/destination/skipstone/AngerManagementApp/
   ./gradlew assembleDebug
   ```
   
   The APK will be generated at:
   ```
   app/build/outputs/apk/debug/app-debug.apk
   ```

   **Release APK:**
   ```bash
   ./gradlew assembleRelease
   ```
   
   Note: Release builds require signing configuration (see below)

4. **Install and Run on Device/Emulator**

   **Using Android Studio:**
   - Connect an Android device via USB (enable USB debugging)
   - Or start an Android emulator: Tools → Device Manager → Create/Start emulator
   - Click the Run button (green play icon) or press `Shift + F10`

   **Using Command Line:**
   ```bash
   # List connected devices
   adb devices
   
   # Install debug APK
   adb install app/build/outputs/apk/debug/app-debug.apk
   
   # Launch app
   adb shell am start -n com.angermanagement.app/.MainActivity
   ```

### Android Build Configuration

The Android app package name is configured in `Sources/AngerManagementApp/Skip/skip.yml`:
```yaml
package: com.angermanagement.app
```

### Signing Android Release Builds

For release builds, you need to configure signing:

1. **Generate a Keystore** (first time only)
   ```bash
   keytool -genkey -v -keystore anger-management-release.keystore -alias anger-management -keyalg RSA -keysize 2048 -validity 10000
   ```

2. **Create `keystore.properties`** in the Android project root:
   ```properties
   storePassword=your-store-password
   keyPassword=your-key-password
   keyAlias=anger-management
   storeFile=path/to/anger-management-release.keystore
   ```

3. **Update `build.gradle`** (if not already configured):
   ```gradle
   android {
       signingConfigs {
           release {
               def keystorePropertiesFile = rootProject.file("keystore.properties")
               def keystoreProperties = new Properties()
               keystoreProperties.load(new FileInputStream(keystorePropertiesFile))
               
               storeFile file(keystoreProperties['storeFile'])
               storePassword keystoreProperties['storePassword']
               keyAlias keystoreProperties['keyAlias']
               keyPassword keystoreProperties['keyPassword']
           }
       }
       buildTypes {
           release {
               signingConfig signingConfigs.release
           }
       }
   }
   ```

### Troubleshooting Android Build Issues

**Issue: "JAVA_HOME not set"**
```bash
export JAVA_HOME=$(/usr/libexec/java_home -v 17)  # macOS
# OR
export JAVA_HOME=/usr/lib/jvm/java-17-openjdk  # Linux
```

**Issue: "Android SDK not found"**
- Install Android Studio and SDK via Android Studio
- Set ANDROID_HOME environment variable
- Ensure `$ANDROID_HOME/platform-tools` is in PATH

**Issue: Skip transpilation errors**
- Ensure Swift code compiles successfully first: `swift build`
- Check Skip version compatibility (currently 0.10.11)
- Review Skip documentation for platform-specific limitations

**Issue: Gradle sync fails**
- Check internet connection (Gradle downloads dependencies)
- Verify Gradle version compatibility
- Try: `./gradlew --refresh-dependencies`

**Issue: "SDK location not found"**
- Create `local.properties` in Android project root:
  ```properties
  sdk.dir=/path/to/Android/sdk
  ```

---

## Development Workflow

### Making Changes

1. **Edit Swift source files** in `Sources/AngerManagementApp/`
2. **For iOS**: Build and run in Xcode - changes are immediate
3. **For Android**: 
   - Run `swift build` to regenerate Kotlin code
   - Rebuild Android project in Android Studio or via Gradle

### Hot Reload / Live Preview

- **iOS**: Use Xcode's live preview (Canvas) for SwiftUI views
- **Android**: Use Android Studio's Layout Inspector and Live Edit (limited support)

### Testing

**Run iOS Tests:**
```bash
swift test
# Or in Xcode: ⌘ + U
```

**Run Android Tests:**
```bash
cd .build/plugins/outputs/anger-management-app/AngerManagementApp/destination/skipstone/AngerManagementApp/
./gradlew test
```

---

## Project Structure

```
anger-management-app/
├── Sources/
│   └── AngerManagementApp/
│       ├── App/              # App entry point
│       ├── Models/           # Data models
│       ├── Views/            # SwiftUI views
│       ├── ViewModels/       # View models
│       ├── Services/         # Business logic services
│       ├── Utilities/        # Helper utilities
│       └── Skip/
│           └── skip.yml      # Skip configuration
├── Tests/                    # Unit tests
├── Package.swift             # Swift Package Manager manifest
└── .build/                   # Build artifacts (generated)
    └── plugins/outputs/      # Skip-generated Android project
```

---

## Platform-Specific Notes

### iOS
- Minimum deployment target: iOS 17.0
- Uses Core Data for persistence
- Uses Core Haptics for haptic feedback
- Uses Keychain for secure API key storage

### Android
- Minimum SDK: API level 24 (Android 7.0) or as configured by Skip
- Uses Room Database (via Skip's Core Data translation)
- Uses Android Vibration API
- Uses Android Keystore for secure API key storage

---

## Additional Resources

- [Skip Framework Documentation](https://skip.tools/docs)
- [Swift Package Manager Guide](https://swift.org/package-manager/)
- [Android Developer Guide](https://developer.android.com/guide)
- [Xcode Documentation](https://developer.apple.com/documentation/xcode)

---

## Quick Reference Commands

### iOS
```bash
# Open in Xcode
open Package.swift

# Build
swift build

# Test
swift test

# Reset packages
./reset-xcode-packages.sh
```

### Android
```bash
# Generate Android project
swift build

# Build Android APK
cd .build/plugins/outputs/anger-management-app/AngerManagementApp/destination/skipstone/AngerManagementApp/
./gradlew assembleDebug

# Install on device
adb install app/build/outputs/apk/debug/app-debug.apk

# Run tests
./gradlew test
```

---

## Need Help?

If you encounter issues:
1. Check the troubleshooting sections above
2. Review Skip framework documentation
3. Ensure all prerequisites are installed and configured
4. Check that environment variables (JAVA_HOME, ANDROID_HOME) are set correctly
