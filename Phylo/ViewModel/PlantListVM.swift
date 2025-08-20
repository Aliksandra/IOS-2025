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
    var store: PlantStore? = nil
    @Published var plantList: [Plant] = []
    
    @Published var selection = Set<Int>()
}
