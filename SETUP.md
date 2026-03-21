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
- **Xcode 15.0 or later**
- **iOS 14.0 or later** (target deployment)

### Creating the Xcode Project

1. **Create Xcode Project**
   - Open Xcode
   - Go to **File → New → Project**
   - Select **iOS**
   - Choose **App** template
   - Set Product Name: `MyPlant`
   - Set Organization Identifier: `com.mycompany` (or your domain)
   - Select **Swift** as language
   - Select **SwiftUI** as user interface
   - Select a folder to save (the MyPlant folder in this repo)

2. **Delete Default Files**
   - Delete the default `ContentView.swift` file
   - Delete `MyPlantApp.swift` (we'll replace it)

3. **Add Swift Files**
   - Copy all `.swift` files from this repo into your Xcode project
   - When prompted, select "Create groups" for folders

4. **Add Core Data Model**
   - Copy the `MyPlant.xcdatamodeld` folder into the project
   - Ensure it's added to the target

5. **Configure Project Settings**
   - Select the project root in navigator
   - Select the target "MyPlant"
   - Go to **Build Phases**
   - Ensure all `.swift` files are in the "Compile Sources" section

### Project Features

✅ **Implemented Features:**
- Add new plants with custom types
- Track watering schedules for each plant
- Mark plants as watered with one tap
- View upcoming watering dates
- Persistent storage using CoreData
- Push notifications for watering reminders
- Edit plant information
- Delete plants from collection
- See plant care tips based on type
- Show plants needing water soon

### Supported Plant Types

The app includes the following preset plant types:
- Succulents (Every 21 days)
- Cacti (Every 42 days)
- Pothos (Devil's Ivy) (Weekly)
- Snake Plant (Monthly)
- Spider Plant (Every 5 days)
- Monstera (Weekly)
- ZZ Plant (Monthly)
- Fern (Every 3 days)
- Orchid (Weekly)
- Aloe Vera (Every 28 days)
- Ficus Lyrata (Weekly)

### Building and Running

1. **Select Simulator or Device**
   - Connect an iOS device, or
   - Select a simulator from the scheme selector (top of Xcode window)

2. **Build and Run**
   - Press `Cmd + R` or click the Play button
   - The app will build and launch on your selected device

3. **Request Notification Permission**
   - When the app first launches, you'll be prompted to allow notifications
   - Grant permission to receive watering reminders

### Testing the App

1. **Add a Plant**
   - Tap the "+" button
   - Enter plant name and location
   - Select plant type (watering frequency auto-populates)
   - Tap Save

2. **Water a Plant**
   - Tap the checkmark icon on any plant
   - The "Last Watered" date updates
   - Next watering date advances by the plant's watering frequency

3. **View Details**
   - Tap the info icon to see full plant details
   - Edit plant information
   - Delete plant if needed

4. **Check Notifications**
   - Reminders schedule automatically when you add plants
   - Scheduled for the next watering date

## Architecture

### MVVM Pattern
- **Models**: `Plant.swift` - Data structures
- **ViewModels**: `PlantViewModel.swift` - Business logic and data management
- **Views**: SwiftUI components in Views folder

### Services
- **CoreDataManager**: Handles all database operations
- **NotificationManager**: Manages push notification scheduling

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

### Build Fails
- Ensure all files are added to the target
- Check that Core Data model is properly integrated
- Verify Xcode version is 15.0 or later

### Notifications Not Working
- Grant notification permission when prompted
- Check System Preferences → Notifications → MyPlant

### Data Not Persisting
- Ensure CoreDataManager is properly initialized
- Check that PlantEntity is included in Core Data model

## Support

For issues or questions, please open an issue in the repository.
