import SwiftUI

struct MainView: View {
    @StateObject var viewModel = PlantViewModel()
    @State private var selectedTab = 0
    
    var body: some View {
        ZStack {
            TabView(selection: $selectedTab) {
                // Home Tab
                HomeTabView(viewModel: viewModel)
                    .tabItem {
                        Image(systemName: "house.fill")
                        Text("Home")
                    }
                    .tag(0)
                
                // Care Tab
                CareView(viewModel: viewModel)
                    .tabItem {
                        Image(systemName: "leaf.fill")
                        Text("Care")
                    }
                    .tag(1)
            }
            .accentColor(.green)
        }
        .onAppear {
            UITabBar.appearance().backgroundColor = .systemBackground
        }
    }
}

struct HomeTabView: View {
    @ObservedObject var viewModel: PlantViewModel
    @State private var showingAddPlant = false
    
    var body: some View {
        ZStack(alignment: .topLeading) {
                // Full screen background - extends under Dynamic Island and home indicator
                Color(.systemBackground)
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Title bar - respects top safe area (below Dynamic Island)
                    HStack {
                        Text("MyPlant")
                            .font(.title)
                            .fontWeight(.bold)
                        Spacer()
                        Button(action: { showingAddPlant = true }) {
                            Image(systemName: "plus")
                                .font(.headline)
                                .foregroundColor(.blue)
                        }
                    }
                    .padding()
                    .padding(.top, 8)
                    
                    // Main content - fills remaining space
                    if viewModel.plants.isEmpty {
                        VStack(spacing: 30) {
                            Spacer()
                            
                            // Plant pot illustration
                            VStack(spacing: 0) {
                                // Plant leaves
                                VStack(spacing: 8) {
                                    HStack(spacing: 12) {
                                        MainLeafShape()
                                            .fill(Color.green.opacity(0.8))
                                            .frame(width: 20, height: 40)
                                            .rotationEffect(.degrees(-25))
                                        
                                        MainLeafShape()
                                            .fill(Color.green)
                                            .frame(width: 24, height: 50)
                                        
                                        MainLeafShape()
                                            .fill(Color.green.opacity(0.8))
                                            .frame(width: 20, height: 40)
                                            .rotationEffect(.degrees(25))
                                    }
                                    .frame(height: 60)
                                }
                                
                                // Soil
                                RoundedRectangle(cornerRadius: 8)
                                    .fill(Color(red: 0.6, green: 0.4, blue: 0.2))
                                    .frame(height: 15)
                                
                                // Pot
                                VStack(spacing: 0) {
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(LinearGradient(
                                            gradient: Gradient(colors: [
                                                Color(red: 0.9, green: 0.6, blue: 0.3),
                                                Color(red: 0.85, green: 0.55, blue: 0.25)
                                            ]),
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        ))
                                        .frame(height: 80)
                                }
                            }
                            .frame(width: 120, height: 180)
                            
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
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            }
        .sheet(isPresented: $showingAddPlant) {
            AddPlantView(viewModel: viewModel, isPresented: $showingAddPlant)
        }
    }
}

struct MainLeafShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let width = rect.width
        let height = rect.height
        
        path.move(to: CGPoint(x: width / 2, y: 0))
        path.addCurve(
            to: CGPoint(x: 0, y: height / 2),
            control1: CGPoint(x: 0, y: height / 3),
            control2: CGPoint(x: 0, y: height / 3)
        )
        path.addCurve(
            to: CGPoint(x: width / 2, y: height),
            control1: CGPoint(x: 0, y: 2 * height / 3),
            control2: CGPoint(x: 0, y: 2 * height / 3)
        )
        path.addCurve(
            to: CGPoint(x: width, y: height / 2),
            control1: CGPoint(x: width, y: 2 * height / 3),
            control2: CGPoint(x: width, y: 2 * height / 3)
        )
        path.addCurve(
            to: CGPoint(x: width / 2, y: 0),
            control1: CGPoint(x: width, y: height / 3),
            control2: CGPoint(x: width, y: height / 3)
        )
        return path
    }
}

#Preview {
    MainView()
}
