# MyPlant iOS App - Setup Guide

## Project Structure

```
MyPlant/
├── MyPlant/
│   ├── Models/
│   │   └── Plant.swift              # Data models for plants
│   ├── Views/
│   │   ├── ContentView.swift        # Main app view
│   │   ├── AddPlantView.swift       # Add new plant screen
│   │   ├── PlantDetailView.swift    # Plant details & editing
│   │   └── PlantListItemView.swift  # Plant list item component
│   ├── ViewModels/
│   │   └── PlantViewModel.swift     # Plant data management
│   ├── Services/
│   │   ├── CoreDataManager.swift    # Local persistence
│   │   └── NotificationManager.swift # Push notifications
│   ├── MyPlantApp.swift             # App entry point
│   ├── MyPlant.xcdatamodeld/        # Core Data model
│   └── Assets.xcassets/             # Images and assets
├── .gitignore
└── MyPlant.xcodeproj/               # Xcode project file
```

## Setup Instructions

### Prerequisites

- **macOS 13.0 or later**
- **Xcode 15.0 or later** (for building only)
- **VS Code** (for editing code)
- **iOS 14.0 or later** (target deployment)

### Quick Start Workflow

This setup uses **VS Code for editing code** and **Xcode for building/running the app**. Follow these steps once:

1. Create the Xcode project (Xcode only)
2. Move code files to the project (one-time setup)
3. Edit code in VS Code going forward
4. Build and test in Xcode

## Step 1: Create Xcode Project (First Time Only)

1. **Open Xcode**
   - Launch Xcode on your Mac

2. **Create New Project**
   - Go to **File → New → Project**
   - Select **iOS**
   - Choose **App** template
   - Click **Next**

3. **Configure Project**
   - **Product Name**: `MyPlant`
   - **Team**: Select your team (or "None")
   - **Organization Identifier**: `com.mycompany` (or your domain)
   - **Language**: Swift
   - **User Interface**: SwiftUI
   - Click **Next**

4. **Save Location**
   - Choose the `MyPlant` folder in your workspace
   - Click **Create**

5. **Delete Default Files in Xcode**
   - In Xcode, select `ContentView.swift` → Right-click → Delete → Remove Reference
   - Select `MyPlantApp.swift` → Right-click → Delete → Remove Reference

## Step 2: Add Code Files to Xcode Project

1. **Drag and Drop in Xcode**
   - In Xcode's project navigator (left panel), right-click on the **MyPlant** folder
   - Select **Add Files to "MyPlant"...**
   - Navigate to this repository's `MyPlant/MyPlant/` folder
   - Select all folders: `Models`, `Views`, `ViewModels`, `Services`
   - Make sure **"Copy items if needed"** is checked
   - Make sure **"MyPlant" target** is selected
   - Click **Add**

2. **Verify Files Added**
   - In Xcode navigator, you should see:
     - Models/ (with Plant.swift)
     - Views/ (with all view files)
     - ViewModels/ (with PlantViewModel.swift)
     - Services/ (with CoreDataManager.swift and NotificationManager.swift)

3. **Verify Core Data Model**
   - The `MyPlant.xcdatamodeld` file should already be in your project
   - In Xcode, select it and verify the PlantEntity is configured
   - If missing, drag the `MyPlant.xcdatamodeld` folder into Xcode

## VS Code + Xcode Workflow Overview

```
VS Code (Code Editing)          Xcode (Build & Testing)
         ↓                               ↑
    Edit Swift files      ←→    Watches for changes
    Save changes                Compiles code
    Navigate code                Runs simulator
    View file structure          Tests app
         ↓                               ↑
    Save all files               Press Cmd+R
         └──────→ Xcode rebuilds app ←───┘
```

**One-time setup**: Create Xcode project and link files  
**Daily workflow**: Edit in VS Code → Build in Xcode

---

### Project Features

✅ **Implemented Features:**
- ✅ Add new plants with custom types
- ✅ Track watering schedules for each plant
- ✅ Mark plants as watered with one tap
- ✅ View upcoming watering dates
- ✅ Calculate days until next watering
- ✅ Persistent storage using CoreData
- ✅ Push notifications for watering reminders
- ✅ Edit plant information
- ✅ Delete plants from collection
- ✅ See plant care tips based on type
- ✅ Show plants needing water soon

### Supported Plant Types

The app includes 11 preset plant types with automatic watering frequencies:

| Plant Type | Frequency |
|---|---|
| Succulents | Every 21 days |
| Cacti | Every 42 days |
| Pothos (Devil's Ivy) | Weekly |
| **Snake Plant** | **Monthly** |
| Spider Plant | Every 5 days |
| Monstera | Weekly |
| **ZZ Plant** | **Monthly** |
| Fern | Every 3 days |
| Orchid | Weekly |
| Aloe Vera | Every 28 days |
| **Ficus Lyrata** | **Weekly** |

## Step 3: Edit Code in VS Code (Daily Workflow)

1. **Open Workspace in VS Code**
   - In VS Code, open the entire `plant-watering-system` folder
   - The `MyPlant/MyPlant/` folder contains all Swift source files

2. **Edit Swift Files**
   - Edit any `.swift` files in the `Views`, `Models`, `Services`, and `ViewModels` folders
   - Save changes with `Cmd + S`
   - Xcode automatically detects changes

3. **Recommended VS Code Extensions** (Optional)
   - Install "Swift" extension for syntax highlighting
   - Install "SwiftUI Preview" for better code navigation

## Step 4: Build and Run in Xcode

1. **Open Xcode Project**
   - Go to `MyPlant/MyPlant.xcodeproj/` and double-click to open in Xcode, OR
   - Run this command in terminal: `open MyPlant/MyPlant.xcodeproj`

2. **Select Target Device/Simulator**
   - At the top of Xcode, click the device selector (next to the Play button)
   - Choose either:
     - An iOS simulator (iPhone 15, etc.)
     - An actual iOS device (if connected)

3. **Build and Run**
   - Press `Cmd + R` or click the Play button (▶)
   - Wait for the build to complete (first build takes longer)
   - App launches automatically on the selected device/simulator

4. **Grant Notification Permission**
   - When app first launches, allow notification permission
   - This enables watering reminders

## Testing Workflow

### Add a Plant
1. Tap the **"+" button** in the top right
2. Enter plant name (e.g., "My Monstera")
3. Enter location (e.g., "Living Room")
4. Select plant type (watering frequency auto-populates)
5. Tap **Save**

### Water a Plant
1. Tap the **checkmark icon** on any plant in the list
2. "Last Watered" date updates to today
3. "Next Watering" date advances by the plant's frequency

### View Plant Details
1. Tap the **info icon** (ⓘ) on any plant
2. See full plant information
3. **Edit** plant details (name, location, notes)
4. **Water Now** button if plant needs water
5. **Delete** plant if needed

### Check Watering Reminders
- App automatically schedules notifications for each plant
- Reminders appear on the next watering date
- Check iOS Notifications settings to adjust alert style

## Project Architecture

### MVVM Pattern
The app follows the **Model-View-ViewModel** architecture:

- **Models** (`Plant.swift`) 
  - `Plant` struct: Core data structure
  - `PlantEntity`: CoreData persistence entity
  - `PlantType`: Preset plant types with watering schedules

- **ViewModels** (`PlantViewModel.swift`)
  - `@ObservedObject` for reactive UI updates
  - Handles all business logic
  - Manages notifications and data persistence

- **Views** (SwiftUI files)
  - `ContentView`: Main app screen (list of plants)
  - `AddPlantView`: Form to add new plants
  - `PlantDetailView`: Full plant details and editing
  - `PlantListItemView`: Reusable plant list item component

### Services
- **CoreDataManager**: SQLite database operations (CRUD)
- **NotificationManager**: Push notification scheduling

## Next Steps / Future Enhancements

1. **Photo Gallery** - Add plant photos
2. **Watering History** - Detailed logging of watering events
3. **Plant Health Analytics** - Track plant growth over time
4. **Care Guides** - Detailed care instructions per plant
5. **Weather Integration** - Auto-adjust watering based on weather
6. **Sharing** - Share plant collection with family
7. **iPad Support** - Optimize for larger screens
8. **iCloud Sync** - Sync across devices

## Troubleshooting

### Build Issues

**"File not found" errors in Xcode**
- In Xcode, go to **Build Settings** → Search "Build Phases"
- Click **Compile Sources**
- Ensure all `.swift` files are listed
- If missing, drag them from navigator into this section

**Core Data model not working**
- Select `MyPlant.xcdatamodeld` in navigator
- Open On Right panel, verify **PlantEntity** exists
- Delete and re-add if corrupted

**Build fails after code changes**
- Press `Cmd + Shift + K` to clean build folder
- Then press `Cmd + R` to rebuild

### Code Won't Update in Running App

**Changes not appearing after editing in VS Code**
- Make sure you saved the file (`Cmd + S` in VS Code)
- In Xcode, press `Cmd + R` again to rebuild
- Xcode monitors changes but needs to recompile

### Notifications Not Working

- Open **Settings → Notifications → MyPlant**
- Enable **Allow Notifications**
- Check **Critical** or **Time Sensitive** is enabled

### Data Not Persisting

- Xcode simulator might reset between rebuilds
- To preserve data, don't delete the app
- Go to **Device → Erase All Content and Settings** only if needed

## Daily Workflow Summary

| Task | Where | How |
|------|-------|-----|
| **Edit code** | VS Code | Open and edit `.swift` files, save with `Cmd + S` |
| **View file structure** | VS Code | Navigate folders in the explorer |
| **Build app** | Xcode | Press `Cmd + R` |
| **Test on device** | Xcode | Select simulator/device, press `Cmd + R` |
| **View logs/errors** | Xcode | Bottom panel shows build output |
| **Debug** | Xcode | Set breakpoints, use console |

## Useful Commands

```bash
# Open Xcode from terminal
open MyPlant/MyPlant.xcodeproj

# Clean build folder
xcodebuild clean -scheme MyPlant

# Build from command line (if needed)
xcodebuild -scheme MyPlant -configuration Debug
```
