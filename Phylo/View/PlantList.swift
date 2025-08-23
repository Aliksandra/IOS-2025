//
//  PlantList.swift
//  Phylo

import Foundation
import SwiftUI

struct PlantList: View {
    @EnvironmentObject private var store: PlantStore
    
    @ObservedObject private var vm: PlantListVM = PlantListVM()
    
    var body: some View {
        VStack {
            List($store.userPlants) { $plant in
                NavigationLink {
                    PlantView(plant: $plant)
                } label: {
                    Text(plant.givenName)
                }
            }
            NavigationLink {
                PlantNetView()
            } label: {
                Text("Discover a plant")
            }
            
            Spacer()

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
                store.getPlants()
            }
    }
}

#Preview {
    NavigationView {
        PlantList()
    }.environmentObject(PlantStore())
}

