# MyPlant iOS App - Setup & Development Guide

> **All code is production-ready!** Just open the Xcode project and build.

## Project Structure

```
MyPlant/
├── MyPlant/                         # ✅ All production-ready code
│   ├── Models/Plant.swift
│   ├── Views/
│   │   ├── ContentView.swift
│   │   ├── AddPlantView.swift
│   │   ├── PlantDetailView.swift
│   │   └── PlantListItemView.swift
│   ├── ViewModels/PlantViewModel.swift
│   ├── Services/
│   │   ├── CoreDataManager.swift
│   │   └── NotificationManager.swift
│   ├── MyPlantApp.swift
│   ├── MyPlant.xcdatamodeld/        # Core Data model
│   └── Assets.xcassets/
├── MyPlant.xcodeproj/               # ✅ Pre-configured Xcode project
└── .gitignore
```

## Requirements

- **macOS 13.0+**
- **Xcode 15.0+**
- **iOS 14.0+** deployment target

## Quick Start (2 Simple Steps!)

### 1️⃣ Open the Project

The Xcode project is already configured and included in the repo. Just open it:

```bash
open MyPlant/MyPlant.xcodeproj
```

Or double-click `MyPlant/MyPlant.xcodeproj` in Finder.

### 2️⃣ Build and Run

In Xcode:
1. Select your target at the top (iPhone Simulator recommended)
2. Press `Cmd + R` or click the Play button (▶)

✅ **That's it!** The app builds and launches automatically.

---

## Development Workflow

### Editing Code

All code is located in `MyPlant/MyPlant/` and ready to edit:

**Option 1: VS Code** (recommended)
```bash
code plant-watering-system
# Edit files in MyPlant/MyPlant/ folder
# All files are production-ready
```

**Option 2: Xcode**
- Edit files directly in Xcode editor
- Full IDE features included

### Making Changes

1. Edit `.swift` files in `MyPlant/MyPlant/`
2. Save your changes (`Cmd + S`)
3. Switch to Xcode
4. Press `Cmd + R` to rebuild and test

---

## ✨ Features

✅ Add and manage plants  
✅ Track watering schedules  
✅ One-tap watering  
✅ Push notifications  
✅ Persistent storage (CoreData)  
✅ 11 plant types with auto-schedules  
✅ Plant details & editing  
✅ Delete plants  

### Supported Plants

- Succulents (21 days)
- Cacti (42 days)
- Pothos (7 days)
- **Snake Plant (30 days)**
- Spider Plant (5 days)
- Monstera (7 days)
- **ZZ Plant (30 days)**
- Fern (3 days)
- Orchid (7 days)
- Aloe Vera (28 days)
- **Ficus Lyrata (7 days)**

---

## Testing the App

### Add a Plant
1. Tap "+" button
2. Enter name & location
3. Select plant type (frequency auto-fills)
4. Tap Save

### Water a Plant
1. Tap ✓ checkmark
2. Last watered date updates
3. Next watering advances

### View Details
1. Tap ⓘ info icon
2. See full info
3. Edit or delete as needed

### Notifications
- Permission requested at app launch
- Reminders scheduled automatically
- Check iOS Settings if not working

---

## Architecture

### MVVM + Services

```
Models/Plant.swift
  ↓
ViewModels/PlantViewModel.swift  
  ↓
Views/ContentView.swift + others
  ↓
Services/
  ├── CoreDataManager.swift (persistence)
  └── NotificationManager.swift (reminders)
```

---

## Troubleshooting

| Issue | Solution |
|-------|----------|
| **Build fails with file errors** | `Cmd + Shift + K` (clean), then `Cmd + R` |
| **Changes don't appear in app** | Save file (`Cmd + S`), rebuild with `Cmd + R` |
| **Notifications not working** | Settings → Notifications → Allow MyPlant |
| **Data not saving** | Simulator data resets; don't delete app between runs |

---

## Commands

```bash
# Open project
open MyPlant/MyPlant.xcodeproj

# Clean build
xcodebuild clean -scheme MyPlant
```

---

## Next Steps

- Add plant photos
- Watering history
- Plant health analytics
- Weather integration
- iPad support
- iCloud sync

---

**That's it! Code is production-ready. Just open and build.** 🌿
