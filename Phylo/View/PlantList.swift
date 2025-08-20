//
//  PlantList.swift
//  Phylo

import Foundation
import SwiftUI

struct PlantList: View {
    @EnvironmentObject private var store: PlantStore
    
    @ObservedObject private var vm: PlantListVM = PlantListVM()
    
    var body: some View {
        List($vm.plantList) { $plant in
            NavigationLink {
                PlantView(plant: $plant)
            } label: {
                Text(plant.givenName)
            }
        }.navigationBarTitle(Text("Phylo"))
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    NavigationLink {
                        AddEditPlant()
                    } label: {
                        Image(systemName: "plus.circle")
                    }
                }
            }
            .onAppear {
                vm.store = store
                vm.plantList = store.userPlants
            }
    }
}

#Preview {
    NavigationView {
        PlantList()
    }.environmentObject(PlantStore())
}

