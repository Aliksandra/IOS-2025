//
//  PlantViewVM.swift
//  Phylo
//
//  Created by Sasha  on 01/08/2025.
//

import Foundation

class PlantViewVM: ObservableObject {
    @Published var plant: Plant
    
    @Published var isEditing = false;
    @Published var name: String
    
    init(plant: Plant) {
        self.plant = plant;
        self.name = plant.givenName
    }
        
    var imageURL: URL? { URL(string: plant.images[0]) }
    
    func editPlant() {
        isEditing = true
    }
}
