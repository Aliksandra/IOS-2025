//
//  PlantStore.swift
//  Phylo
//
//  Created by Sasha  on 09/08/2025.
//

import SwiftUI

class PlantStore: ObservableObject {
    @Published var userPlants = plants
    
    private var lastPlantIndex = 4
    
    func addPlant(plant: Plant) {
        var plant = plant
        plant.id = lastPlantIndex
        lastPlantIndex += 1
        userPlants.append(plant)
        print(userPlants)
    }
}
