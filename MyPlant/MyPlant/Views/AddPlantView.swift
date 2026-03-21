import SwiftUI

struct AddPlantView: View {
    @ObservedObject var viewModel: PlantViewModel
    @Binding var isPresented: Bool
    
    @State private var plantName = ""
    @State private var selectedPlantType = "Pothos (Devil's Ivy)"
    @State private var location = ""
    @State private var notes = ""
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Plant Information")) {
                    TextField("Plant Name", text: $plantName)
                        .textContentType(.none)
                    
                    Picker("Plant Type", selection: $selectedPlantType) {
                        ForEach(PlantType.all, id: \.name) { type in
                            Text(type.name).tag(type.name)
                        }
                    }
                    
                    TextField("Location", text: $location)
                        .textContentType(.none)
                }
                
                Section(header: Text("Plant Details")) {
                    if let plantType = PlantType.all.first(where: { $0.name == selectedPlantType }) {
                        HStack {
                            Text("Watering Frequency")
                            Spacer()
                            Text("Every \(plantType.wateringFrequencyDays) days")
                                .foregroundColor(.gray)
                        }
                        
                        Text(plantType.description)
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                }
                
                Section(header: Text("Notes (Optional)")) {
                    TextEditor(text: $notes)
                        .frame(height: 100)
                }
            }
            .navigationTitle("Add New Plant")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        isPresented = false
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        if !plantName.isEmpty && !location.isEmpty {
                            viewModel.addPlant(
                                name: plantName,
                                type: selectedPlantType,
                                location: location
                            )
                            isPresented = false
                        }
                    }
                    .disabled(plantName.isEmpty || location.isEmpty)
                }
            }
        }
    }
}

#Preview {
    @State var isPresented = true
    return AddPlantView(viewModel: PlantViewModel(), isPresented: $isPresented)
}
