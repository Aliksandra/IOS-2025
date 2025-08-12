//
//  PlantPictureListVM.swift
//  Phylo
//
//  Created by Sasha  on 10/08/2025.
//

import SwiftUI

class PlantPictureListVM: ObservableObject {
    
    private var plant: Plant? = nil
    
    init(plant: Plant? = nil) {
        self.plant = plant
    }
}
