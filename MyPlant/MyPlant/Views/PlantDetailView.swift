import SwiftUI

struct PlantDetailView: View {
    let plant: Plant
    @ObservedObject var viewModel: PlantViewModel
    @Environment(\.presentationMode) var presentationMode
    @State private var isEditing = false
    @State private var editedName = ""
    @State private var editedLocation = ""
    @State private var editedNotes = ""
    
    var body: some View {
        Form {
            Section(header: Text("Plant Information")) {
                if isEditing {
                    TextField("Plant Name", text: $editedName)
                    TextField("Location", text: $editedLocation)
                } else {
                    HStack {
                        Text("Name")
                        Spacer()
                        Text(plant.name)
                            .fontWeight(.semibold)
                    }
                    
                    HStack {
                        Text("Type")
                        Spacer()
                        Text(plant.type)
                            .fontWeight(.semibold)
                    }
                    
                    HStack {
                        Text("Location")
                        Spacer()
                        Text(plant.location)
                            .fontWeight(.semibold)
                    }
                }
            }
            
            Section(header: Text("Watering Schedule")) {
                HStack {
                    Text("Frequency")
                    Spacer()
                    Text("Every \(plant.wateringFrequencyDays) days")
                        .fontWeight(.semibold)
                }
                
                HStack {
                    Text("Last Watered")
                    Spacer()
                    Text(plant.lastWateredDate, style: .date)
                        .fontWeight(.semibold)
                }
                
                HStack {
                    Text("Next Watering")
                    Spacer()
                    Text(plant.nextWateringDate, style: .date)
                        .fontWeight(.semibold)
                        .foregroundColor(plant.needsWatering ? .red : .blue)
                }
                
                if plant.needsWatering {
                    Button(action: { viewModel.waterPlant(plant) }) {
                        Label("Water Now", systemImage: "waterdrop.fill")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .foregroundColor(.white)
                            .background(Color.green)
                            .cornerRadius(8)
                    }
                }
            }
            
            Section(header: Text("Details")) {
                Text(viewModel.getPlantTypeDescription(plant.type))
                    .font(.caption)
                    .foregroundColor(.gray)
                
                HStack {
                    Text("Created")
                    Spacer()
                    Text(plant.createdDate, style: .date)
                        .font(.caption)
                        .foregroundColor(.gray)
                }
            }
            
            Section(header: Text("Notes")) {
                if isEditing {
                    TextEditor(text: $editedNotes)
                        .frame(height: 100)
                } else {
                    if let notes = plant.notes, !notes.isEmpty {
                        Text(notes)
                    } else {
                        Text("No notes")
                            .foregroundColor(.gray)
                    }
                }
            }
            
            Section {
                Button(action: {
                    viewModel.deletePlant(plant)
                    presentationMode.wrappedValue.dismiss()
                }) {
                    Label("Delete Plant", systemImage: "trash")
                        .frame(maxWidth: .infinity)
                        .foregroundColor(.red)
                }
            }
        }
        .navigationTitle(plant.name)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(isEditing ? "Done" : "Edit") {
                    if isEditing {
                        var updatedPlant = plant
                        updatedPlant.name = editedName
                        updatedPlant.location = editedLocation
                        updatedPlant.notes = editedNotes
                        viewModel.updatePlant(updatedPlant)
                    } else {
                        editedName = plant.name
                        editedLocation = plant.location
                        editedNotes = plant.notes ?? ""
                    }
                    isEditing.toggle()
                }
            }
        }
        .onAppear {
            editedName = plant.name
            editedLocation = plant.location
            editedNotes = plant.notes ?? ""
        }
    }
}

#Preview {
    let examplePlant = Plant(
        name: "Pothos",
        type: "Pothos (Devil's Ivy)",
        location: "Living Room",
        wateringFrequencyDays: 7,
        lastWateredDate: Date(timeIntervalSinceNow: -3 * 24 * 3600)
    )
    NavigationView {
        PlantDetailView(plant: examplePlant, viewModel: PlantViewModel())
    }
}
