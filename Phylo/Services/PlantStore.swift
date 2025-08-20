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
        
        let index = userPlants.firstIndex(where: {listPlant in
            listPlant.id == plant.id
        })
        
        guard let index = index else {
            print("No such plant to delete")
            return
        }
        
        userPlants.remove(at: index)
        print(userPlants)
    }
    
    func updatePlant(plant: Plant) {
        print("Updating the plant")
        var index = userPlants.firstIndex(where: {listPlant in
            listPlant.id == plant.id
        })
        
        guard var index = index else {
            print("No such plant to update")
            return
        }
        
        userPlants.remove(at: index)
        userPlants.insert(plant, at: index)
    }
}
