# How to Run the App in Xcode (Step-by-Step)

## The Problem
This is a Swift Package Manager library, not a standalone Xcode app project. Xcode can run it, but you need to configure it correctly.

## Solution: Run in Xcode

### Step 1: Open the Project
```bash
open Package.swift
```

### Step 2: Wait for Xcode to Load
- Wait for the progress bar at the top to finish
- Wait for "Resolving Package Graph" to complete
- This may take 1-2 minutes on first open

### Step 3: Configure the Scheme
1. **Click on the scheme selector** (top left, next to the stop button)
2. Select **"AngerManagementApp"**
3. **Click on the destination selector** (next to the scheme)
4. Select **"iPhone 16e"** (or any iOS Simulator)

### Step 4: Edit the Scheme (IMPORTANT!)
If the Run button is grayed out or disabled:

1. Go to **Product > Scheme > Edit Scheme...** (or press `⌘ + <`)
2. In the left sidebar, select **"Run"**
3. In the **"Info"** tab:
   - **Build Configuration**: Debug
   - **Executable**: Select **"AngerManagementApp"** from the dropdown
     - If it's not in the list, click the dropdown and select "Other..."
     - Navigate to: `DerivedData/Build/Products/Debug-iphonesimulator/AngerManagementApp.app`
4. In the **"Options"** tab:
   - Make sure "Debug executable" is checked
5. Click **"Close"**

### Step 5: Run the App
1. Press **`⌘ + R`** (Command + R)
   - OR click the **Play button** in the toolbar
   - OR go to **Product > Run**

### Step 6: If It Still Doesn't Work

**Option A: Reset Xcode's Package Cache**
1. Close Xcode completely
2. Run: `./reset-xcode-packages.sh`
3. Reopen Xcode: `open Package.swift`
4. Wait for packages to resolve
5. Try running again

**Option B: Create a Wrapper App Project**
1. In Xcode: **File > New > Project**
2. Choose **iOS > App**
3. Name it "AngerManagementAppRunner"
4. **File > Add Package Dependencies...**
5. Click **"Add Local..."**
6. Select this directory (`/Users/ernest/raid/anger-management-app`)
7. In your new app's main file, add:
   ```swift
   import AngerManagementApp
   ```
8. Delete the default ContentView and use the package's views
9. Run the new project

## Quick Command Reference

```bash
# Boot simulator
xcrun simctl boot "iPhone 16e"
open -a Simulator

# Build (but won't run automatically)
xcodebuild -scheme AngerManagementApp -destination 'platform=iOS Simulator,name=iPhone 16e,OS=26.0' build

# Open in Xcode
open Package.swift
```

## Why This Happens
Swift Package Manager libraries with `@main` can be run, but Xcode needs the scheme configured correctly. The scheme tells Xcode:
- What to build
- What executable to run
- Where to run it

Since this is a library (not an app project), Xcode sometimes doesn't auto-configure the scheme for running.

## Still Having Issues?
1. Check Xcode console for errors (View > Debug Area > Activate Console)
2. Make sure you're using Xcode 15.0 or later
3. Try a different simulator (iPhone 15 Pro, etc.)
4. Check that iOS 17.0+ SDK is installed
