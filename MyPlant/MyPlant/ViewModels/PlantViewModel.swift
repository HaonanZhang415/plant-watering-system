import Foundation

@MainActor
class PlantViewModel: ObservableObject {
    @Published var plants: [Plant] = []
    @Published var isLoading = false
    
    private let dataManager = CoreDataManager.shared
    private let notificationManager = NotificationManager.shared
    
    init() {
        fetchPlants()
        requestNotificationPermission()
    }
    
    func fetchPlants() {
        isLoading = true
        plants = dataManager.fetchAllPlants()
        isLoading = false
    }
    
    func addPlant(name: String, type: String, location: String) {
        let plantType = PlantType.all.first { $0.name == type }
        let wateringDays = plantType?.wateringFrequencyDays ?? 7
        
        let plant = Plant(
            name: name,
            type: type,
            location: location,
            wateringFrequencyDays: wateringDays
        )
        
        dataManager.addPlant(plant)
        notificationManager.scheduleWateringReminder(for: plant)
        fetchPlants()
    }
    
    func deletePlant(_ plant: Plant) {
        notificationManager.cancelReminder(for: plant)
        dataManager.deletePlant(plant)
        fetchPlants()
    }
    
    func waterPlant(_ plant: Plant) {
        var updatedPlant = plant
        updatedPlant.lastWateredDate = Date()
        
        dataManager.updatePlant(updatedPlant)
        notificationManager.cancelReminder(for: plant)
        notificationManager.scheduleWateringReminder(for: updatedPlant)
        fetchPlants()
    }
    
    func updatePlant(_ plant: Plant) {
        dataManager.updatePlant(plant)
        notificationManager.cancelReminder(for: plant)
        notificationManager.scheduleWateringReminder(for: plant)
        fetchPlants()
    }
    
    func requestNotificationPermission() {
        notificationManager.requestNotificationPermission { granted in
            if granted {
                let plants = self.dataManager.fetchAllPlants()
                self.notificationManager.scheduleAllReminders(for: plants)
            }
        }
    }
    
    // Helper method to get plant type description
    func getPlantTypeDescription(_ type: String) -> String {
        PlantType.all.first { $0.name == type }?.description ?? ""
    }
}
