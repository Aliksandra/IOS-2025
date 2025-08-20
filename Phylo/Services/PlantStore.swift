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
    }
    
    func deletePlant(plant: Plant) {
        userPlants.removeAll(where: { listPlant in
            listPlant.id == plant.id
        })
    }
    
    func updatePlant(plant: Plant) {
        print("Updating the plant")
        var index = userPlants.firstIndex(where: {listPlant in
            listPlant.id == plant.id
        })
        
        guard var index = index else {
            print("No such plant")
            return
        }
        
        userPlants.remove(at: index)
        userPlants.insert(plant, at: index)
    }
}
