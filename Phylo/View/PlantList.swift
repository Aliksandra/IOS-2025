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
            if ($store.userPlants.isEmpty) {
                Text("No plants saved yet")
            } else {
                List($store.userPlants) { $plant in
                    NavigationLink {
                        PlantView(plant: $plant)
                    } label: {
                        Text(plant.givenName)
                    }
                }
            }
            Spacer()
            NavigationLink {
                PlantNetView()
            } label: {
                Text("Discover a plant")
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
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        vm.signOut()
                    } label: {
                        Image(systemName: "rectangle.portrait.and.arrow.right")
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

