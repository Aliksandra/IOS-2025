//
//  PlantViewVM.swift
//  Phylo
//
//  Created by Sasha  on 01/08/2025.
//

import SwiftUI

class PlantViewVM: ObservableObject {
    @Environment(\.dismiss) private var dismiss
    var store: PlantStore? = nil
    @Binding var plant: Plant
    
    init(plant: Binding<Plant>) {
        self._plant = plant
    }
    
    var name: String {
        get { plant.givenName }
        set { plant.givenName = newValue }
    }
    
    var images: [String] {
        get { plant.images }
        set { plant.images = newValue }
    }
    
    var placement: String {
        get { plant.placement }
        set { plant.placement = newValue }
    }
    
    var wateringInterval: Int {
        get { plant.wateringIntervalDays }
        set { plant.wateringIntervalDays = newValue }
    }
        
    var imageURL: URL? { URL(string: plant.images[0]) }
    
    var wateringLabel: String {
        get {
            if plant.wateringIntervalDays == 1 {
                "Needs water every day"
            } else {
                "Needs water every \(plant.wateringIntervalDays) days"
            }
        }
    }
    
    var lastWateredLabel: String {
        get { "Last watered on \(Date(timeIntervalSince1970: plant.lastWatered).formatted())" }
    }
    
    func deletePlant() {
        guard let store = store else {
            print("Store is nil in PlantViewVM")
            return
        }
        store.deletePlant(plant: plant)
    }
    
    func watered() {
        if let store = store {
            plant.lastWatered = Date.now.timeIntervalSince1970
            store.watered(plant: plant)
        }
    }
}
