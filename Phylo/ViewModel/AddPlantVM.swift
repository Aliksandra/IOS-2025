//
//  AddPlantVM.swift
//  Phylo
//
//  Created by Sasha  on 15/08/2025.
//

import SwiftUI
import PhotosUI

class AddPlantVM: ObservableObject {
    var store: PlantStore? = nil
    
    @Published var name = ""
    @Published var type = ""
    @Published var placement = ""
    @Published var sunlight = ""
    @Published var wateringInterval = 1
    @Published var images: [String] = []
    @Published var photoSelection: [PhotosPickerItem] = []
    
    var stepperLabel: String {
        get {"\(wateringInterval) \(wateringInterval > 1 ? "days": "day")"}
    }
    
    func incrementInterval() {
        
    }
    
    func decrementInterval() {
        
    }
    
    func loadImages() {
        
    }
    
    func save() {
        
    }
}
