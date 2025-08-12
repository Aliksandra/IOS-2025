//
//  PlantList.swift
//  Phylo

import Foundation
import SwiftUI

struct PlantList: View {
    @EnvironmentObject private var store: PlantStore
    
    var body: some View {
        List($store.userPlants) { $plant in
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
    }
}

#Preview {
    NavigationView {
        PlantList()
    }.environmentObject(PlantStore())
}

