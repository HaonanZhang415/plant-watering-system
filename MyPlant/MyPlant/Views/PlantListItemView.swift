import SwiftUI

struct PlantListItemView: View {
    let plant: Plant
    @ObservedObject var viewModel: PlantViewModel
    @State private var showingDetails = false
    
    var body: some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 8) {
                Text(plant.name)
                    .font(.headline)
                
                HStack(spacing: 12) {
                    Label(plant.type, systemImage: "leaf")
                        .font(.caption)
                        .foregroundColor(.gray)
                    
                    Label(plant.location, systemImage: "location")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                
                if plant.needsWatering {
                    Label("Needs watering now!", systemImage: "waterdrop.fill")
                        .font(.caption)
                        .foregroundColor(.red)
                } else {
                    let daysUntil = plant.daysUntilWatering
                    Label("Water in \(daysUntil) day\(daysUntil == 1 ? "" : "s")", systemImage: "calendar")
                        .font(.caption)
                        .foregroundColor(.blue)
                }
            }
            
            Spacer()
            
            VStack(spacing: 8) {
                Button(action: {
                    viewModel.waterPlant(plant)
                }) {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.title2)
                        .foregroundColor(.green)
                }
                
                NavigationLink(destination: PlantDetailView(plant: plant, viewModel: viewModel)) {
                    Image(systemName: "info.circle")
                        .font(.title2)
                        .foregroundColor(.blue)
                }
            }
        }
        .padding(.vertical, 8)
    }
}

#Preview {
    let examplePlant = Plant(
        name: "Pothos",
        type: "Pothos (Devil's Ivy)",
        location: "Living Room",
        wateringFrequencyDays: 7
    )
    PlantListItemView(plant: examplePlant, viewModel: PlantViewModel())
}
