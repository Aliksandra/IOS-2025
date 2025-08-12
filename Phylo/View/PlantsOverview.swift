//
//  PlantsOverview.swift
//  Phylo
//
//  Created by Sasha  on 01/08/2025.
//

import Foundation
import SwiftUI

struct PlantsOverview: View {
    
    @ObservedObject var vm: PlantsOverviewVM = PlantsOverviewVM()
    
    var body: some View {
        self.vm.activeView()
    }
}

#Preview {
    PlantsOverview()
}
