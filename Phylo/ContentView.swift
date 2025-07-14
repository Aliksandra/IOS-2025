//
//  ContentView.swift
//  Phylo
//
//  Created by Sasha  on 09/07/2025.
//

import SwiftUI

struct PlantsView: View {
    @StateObject var viewModel = PhyloViewModel()
    @State private var showAddSheet = false

        var body: some View {
            NavigationView {
                List {
                    ForEach(viewModel.plants) { plant in
                        VStack(alignment: .leading) {
                            Text(plant.givenName)
                                .font(.headline)
                            Text("Species: \(plant.plantType)")
                            Text("Water every \(plant.wateringIntervalDays) days")
                            Text("Sunlight: \(plant.sunlight)")
                                .foregroundColor(.gray)
                        }
                    }
                    .onDelete(perform: viewModel.delete)
                }
                .navigationTitle("My Plants")
                .toolbar {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button(action: { showAddSheet = true }) {
                            Image(systemName: "plus")
                        }
                    }
                }
                .sheet(isPresented: $showAddSheet) {
                    AddView { plantType, givenName, wateringInterval, sunlight, placement in
                        viewModel.add(plantType: plantType, givenName: givenName, wateringIntervalDays: wateringInterval, sunlight: sunlight, placement: placement)
                        }
                    }
                }
                .onAppear { viewModel.load() }
            }

}


#Preview {
    PlantsView()
}
