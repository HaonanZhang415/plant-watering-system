import Foundation
import CoreData

@objc(PlantEntity)
class PlantEntity: NSManagedObject, Identifiable {
    @NSManaged var id: UUID
    @NSManaged var name: String
    @NSManaged var type: String
    @NSManaged var location: String
    @NSManaged var wateringFrequencyDays: Int32
    @NSManaged var lastWateredDate: Date
    @NSManaged var createdDate: Date
    @NSManaged var notes: String?
}

struct Plant: Identifiable, Codable {
    var id: UUID
    var name: String
    var type: String
    var location: String
    var wateringFrequencyDays: Int
    var lastWateredDate: Date
    var createdDate: Date
    var notes: String?
    
    init(
        id: UUID = UUID(),
        name: String,
        type: String,
        location: String,
        wateringFrequencyDays: Int,
        lastWateredDate: Date = Date(),
        createdDate: Date = Date(),
        notes: String? = nil
    ) {
        self.id = id
        self.name = name
        self.type = type
        self.location = location
        self.wateringFrequencyDays = wateringFrequencyDays
        self.lastWateredDate = lastWateredDate
        self.createdDate = createdDate
        self.notes = notes
    }
    
    // Calculate next watering date
    var nextWateringDate: Date {
        Calendar.current.date(byAdding: .day, value: wateringFrequencyDays, to: lastWateredDate) ?? Date()
    }
    
    // Check if plant needs watering
    var needsWatering: Bool {
        Date() >= nextWateringDate
    }
    
    // Days until next watering
    var daysUntilWatering: Int {
        Calendar.current.dateComponents([.day], from: Date(), to: nextWateringDate).day ?? 0
    }
}

// Plant types with their default watering frequencies
struct PlantType {
    let name: String
    let wateringFrequencyDays: Int
    let description: String
    
    static let all = [
        PlantType(name: "Succulents", wateringFrequencyDays: 21, description: "Let soil dry out between waterings"),
        PlantType(name: "Cacti", wateringFrequencyDays: 42, description: "Minimal water needed; water less in winter"),
        PlantType(name: "Pothos (Devil's Ivy)", wateringFrequencyDays: 7, description: "Keep soil consistently moist but not waterlogged"),
        PlantType(name: "Snake Plant", wateringFrequencyDays: 30, description: "Drought tolerant; prefers dry conditions"),
        PlantType(name: "Spider Plant", wateringFrequencyDays: 5, description: "Prefers evenly moist soil"),
        PlantType(name: "Monstera", wateringFrequencyDays: 7, description: "Allow top soil to dry slightly between waterings"),
        PlantType(name: "ZZ Plant", wateringFrequencyDays: 30, description: "Very drought tolerant; minimal care needed"),
        PlantType(name: "Fern", wateringFrequencyDays: 3, description: "Prefers consistently moist soil"),
        PlantType(name: "Orchid", wateringFrequencyDays: 7, description: "Special orchid bark; airflow is important"),
        PlantType(name: "Aloe Vera", wateringFrequencyDays: 28, description: "Drought resistant; avoid overwatering"),
        PlantType(name: "Ficus Lyrata", wateringFrequencyDays: 7, description: "Benefits from bright indirect light")
    ]
}
