import SwiftUI

struct ContentView: View {
    @StateObject var viewModel = PlantViewModel()
    @State private var showingAddPlant = false
    
    var body: some View {
        ZStack(alignment: .topLeading) {
            Color(.systemBackground)
                .ignoresSafeArea()
            
            NavigationView {
                ZStack {
                    if viewModel.plants.isEmpty {
                        VStack(spacing: 20) {
                            Spacer()
                            Image(systemName: "leaf.fill")
                                .font(.system(size: 60))
                                .foregroundColor(.green)
                            
                            Text("No Plants Yet")
                                .font(.title2)
                                .fontWeight(.bold)
                            
                            Text("Add your first plant to get started!")
                                .foregroundColor(.gray)
                            
                            Button(action: { showingAddPlant = true }) {
                                Text("Add Plant")
                                    .font(.headline)
                                    .foregroundColor(.white)
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(Color.green)
                                    .cornerRadius(10)
                            }
                            .padding(.horizontal, 40)
                            Spacer()
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                    } else {
                        List {
                            Section(header: Text("Needs Watering Soon")) {
                                let needsWatering = viewModel.plants.filter { $0.daysUntilWatering <= 2 }
                                if needsWatering.isEmpty {
                                    Text("All plants are hydrated!")
                                        .foregroundColor(.green)
                                } else {
                                    ForEach(needsWatering) { plant in
                                        PlantListItemView(plant: plant, viewModel: viewModel)
                                    }
                                }
                            }
                            
                            Section(header: Text("All Plants")) {
                                ForEach(viewModel.plants) { plant in
                                    PlantListItemView(plant: plant, viewModel: viewModel)
                                }
                            }
                        }
                        .listStyle(.insetGrouped)
                    }
                }
                .navigationTitle("MyPlant")
                .toolbar {
                    ToolbarItem(placement: .primaryAction) {
                        Button(action: { showingAddPlant = true }) {
                            Image(systemName: "plus")
                                .font(.headline)
                        }
                    }
                }
                .sheet(isPresented: $showingAddPlant) {
                    AddPlantView(viewModel: viewModel, isPresented: $showingAddPlant)
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .ignoresSafeArea()
    }
}

#Preview {
    ContentView()
}
