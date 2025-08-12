//
//  PlantListVM.swift
//  Phylo
//
//  Created by Sasha  on 31/07/2025.
//

import Foundation
import SwiftUI
import FirebaseAuth

class PlantListVM: ObservableObject {
    
//    @ObservedObject private var stateManager: StateManager
    @State var addMode: Bool = false
    
    @Published var plantList: [Plant]
    
    init(plantList: [Plant]) {
        self.plantList = plantList
    }
    
    func setAddPlant() {
        self.addMode = true
    }
}
