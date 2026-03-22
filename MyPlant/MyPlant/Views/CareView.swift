import SwiftUI

struct CareView: View {
    @ObservedObject var viewModel: PlantViewModel
    @State private var selectedTab: CareTab = .today
    
    enum CareTab {
        case today
        case upcoming
    }
    
    var todayPlants: [Plant] {
        viewModel.plants.filter { $0.needsWatering }
    }
    
    var upcomingPlants: [Plant] {
        viewModel.plants.filter { !$0.needsWatering }.sorted { plant1, plant2 in
            plant1.daysUntilWatering < plant2.daysUntilWatering
        }
    }
    
    var body: some View {
        ZStack {
            Color(.systemBackground)
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Title bar
                HStack {
                    Text("Care Schedule")
                        .font(.title)
                        .fontWeight(.bold)
                    Spacer()
                }
                .padding()
                .padding(.top, 8)
                
                // Tab selection
                HStack(spacing: 0) {
                    VStack(spacing: 8) {
                        Text("Today")
                            .font(.headline)
                            .foregroundColor(selectedTab == .today ? .green : .gray)
                        
                        if selectedTab == .today {
                            RoundedRectangle(cornerRadius: 2)
                                .fill(Color.green)
                                .frame(height: 3)
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .onTapGesture {
                        withAnimation(.easeInOut(duration: 0.2)) {
                            selectedTab = .today
                        }
                    }
                    
                    VStack(spacing: 8) {
                        Text("Upcoming")
                            .font(.headline)
                            .foregroundColor(selectedTab == .upcoming ? .green : .gray)
                        
                        if selectedTab == .upcoming {
                            RoundedRectangle(cornerRadius: 2)
                                .fill(Color.green)
                                .frame(height: 3)
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .onTapGesture {
                        withAnimation(.easeInOut(duration: 0.2)) {
                            selectedTab = .upcoming
                        }
                    }
                }
                .padding(.horizontal)
                .padding(.vertical, 8)
                
                // Content area
                if selectedTab == .today {
                    TodayContentView(plants: todayPlants)
                } else {
                    UpcomingContentView(plants: upcomingPlants)
                }
            }
        }
    }
}

struct TodayContentView: View {
    let plants: [Plant]
    
    var body: some View {
        VStack(spacing: 0) {
            if plants.isEmpty {
                VStack(spacing: 30) {
                    Spacer()
                    Image(systemName: "checkmark.circle.fill")
                        .font(.system(size: 60))
                        .foregroundColor(.green)
                    
                    Text("All Watered!")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Text("Your plants are all hydrated today.")
                        .foregroundColor(.gray)
                    
                    Spacer()
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                ScrollView {
                    VStack(spacing: 12) {
                        Text("Plants needing water today:")
                            .font(.headline)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.horizontal)
                            .padding(.top, 12)
                        
                        ForEach(plants) { plant in
                            PlantCareCard(plant: plant)
                                .padding(.horizontal)
                        }
                        
                        Spacer().frame(height: 20)
                    }
                }
            }
        }
    }
}

struct UpcomingContentView: View {
    let plants: [Plant]
    
    var body: some View {
        VStack(spacing: 0) {
            if plants.isEmpty {
                VStack(spacing: 30) {
                    Spacer()
                    Image(systemName: "calendar")
                        .font(.system(size: 60))
                        .foregroundColor(.blue)
                    
                    Text("No Upcoming Care")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Text("All plants have been watered recently.")
                        .foregroundColor(.gray)
                    
                    Spacer()
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                ScrollView {
                    VStack(spacing: 12) {
                        Text("Upcoming watering schedule:")
                            .font(.headline)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.horizontal)
                            .padding(.top, 12)
                        
                        ForEach(plants) { plant in
                            PlantCareCardWithDays(plant: plant)
                                .padding(.horizontal)
                        }
                        
                        Spacer().frame(height: 20)
                    }
                }
            }
        }
    }
}

struct PlantCareCard: View {
    let plant: Plant
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 6) {
                    Text(plant.name)
                        .font(.headline)
                        .fontWeight(.bold)
                    
                    HStack(spacing: 8) {
                        Image(systemName: "leaf.fill")
                            .foregroundColor(.green)
                            .font(.caption)
                        
                        Text(plant.type)
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                    
                    HStack(spacing: 8) {
                        Image(systemName: "location.fill")
                            .foregroundColor(.gray)
                            .font(.caption)
                        
                        Text(plant.location)
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                }
                
                Spacer()
                
                VStack(alignment: .center, spacing: 4) {
                    Image(systemName: "waterdrop.fill")
                        .font(.system(size: 24))
                        .foregroundColor(.blue)
                    
                    Text("Water")
                        .font(.caption2)
                        .fontWeight(.bold)
                }
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

struct PlantCareCardWithDays: View {
    let plant: Plant
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 6) {
                    Text(plant.name)
                        .font(.headline)
                        .fontWeight(.bold)
                    
                    HStack(spacing: 8) {
                        Image(systemName: "leaf.fill")
                            .foregroundColor(.green)
                            .font(.caption)
                        
                        Text(plant.type)
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                    
                    HStack(spacing: 8) {
                        Image(systemName: "location.fill")
                            .foregroundColor(.gray)
                            .font(.caption)
                        
                        Text(plant.location)
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                }
                
                Spacer()
                
                VStack(alignment: .center, spacing: 4) {
                    Text("\(plant.daysUntilWatering)")
                        .font(.headline)
                        .fontWeight(.bold)
                        .foregroundColor(.green)
                    
                    Text("days")
                        .font(.caption2)
                        .foregroundColor(.gray)
                }
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

#Preview {
    CareView(viewModel: PlantViewModel())
}
