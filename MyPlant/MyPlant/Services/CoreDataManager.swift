import CoreData
import Foundation

class CoreDataManager {
    static let shared = CoreDataManager()
    
    let container: NSPersistentContainer
    var context: NSManagedObjectContext {
        return container.viewContext
    }
    
    init() {
        container = NSPersistentContainer(name: "MyPlant")
        container.loadPersistentStores { _, error in
            if let error = error as NSError? {
                fatalError("Unresolved error \(error), \(error.userInfo)")
            }
        }
        container.viewContext.automaticallyMergesChangesFromParent = true
    }
    
    // MARK: - Plant Operations
    
    func addPlant(_ plant: Plant) {
        let entity = PlantEntity(context: context)
        entity.id = plant.id
        entity.name = plant.name
        entity.type = plant.type
        entity.location = plant.location
        entity.wateringFrequencyDays = Int32(plant.wateringFrequencyDays)
        entity.lastWateredDate = plant.lastWateredDate
        entity.createdDate = plant.createdDate
        entity.notes = plant.notes
        
        save()
    }
    
    func fetchAllPlants() -> [Plant] {
        let request: NSFetchRequest<PlantEntity> = PlantEntity.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(keyPath: \PlantEntity.name, ascending: true)]
        
        do {
            let entities = try context.fetch(request)
            return entities.map { entity in
                Plant(
                    id: entity.id ?? UUID(),
                    name: entity.name ?? "Unknown Plant",
                    type: entity.type ?? "Unknown Type",
                    location: entity.location ?? "Unknown Location",
                    wateringFrequencyDays: Int(entity.wateringFrequencyDays),
                    lastWateredDate: entity.lastWateredDate ?? Date(),
                    createdDate: entity.createdDate ?? Date(),
                    notes: entity.notes
                )
            }
        } catch {
            print("Error fetching plants: \(error)")
            return []
        }
    }
    
    func updatePlant(_ plant: Plant) {
        let request: NSFetchRequest<PlantEntity> = PlantEntity.fetchRequest()
        request.predicate = NSPredicate(format: "id == %@", plant.id as NSUUID)
        
        do {
            let results = try context.fetch(request)
            if let entity = results.first {
                entity.name = plant.name
                entity.type = plant.type
                entity.location = plant.location
                entity.wateringFrequencyDays = Int32(plant.wateringFrequencyDays)
                entity.lastWateredDate = plant.lastWateredDate
                entity.notes = plant.notes
                
                save()
            }
        } catch {
            print("Error updating plant: \(error)")
        }
    }
    
    func deletePlant(_ plant: Plant) {
        let request: NSFetchRequest<PlantEntity> = PlantEntity.fetchRequest()
        request.predicate = NSPredicate(format: "id == %@", plant.id as NSUUID)
        
        do {
            let results = try context.fetch(request)
            if let entity = results.first {
                context.delete(entity)
                save()
            }
        } catch {
            print("Error deleting plant: \(error)")
        }
    }
    
    func updateLastWateredDate(for plant: Plant) {
        var updatedPlant = plant
        updatedPlant.lastWateredDate = Date()
        updatePlant(updatedPlant)
    }
    
    // MARK: - Core Data Stack
    
    func save() {
        if context.hasChanges {
            do {
                try context.save()
            } catch {
                print("Error saving context: \(error)")
            }
        }
    }
}
