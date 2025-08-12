//
//  PlantsOverviewVM.swift
//  Phylo
//
//  Created by Sasha  on 01/08/2025.
//

import Foundation
import SwiftUI

class PlantsOverviewVM: ObservableObject {
    
    @State var adding: Bool = false
    
    func activeView() -> some View {
        if (adding) {
            return VStack {
                Text("Adding")
                Button(action: {
                    self.adding = false
                }, label: {
                    Text("Switch")
                })
            }
        } else {
            return VStack {
                Text("Editing")
                Button(action: {
                    self.adding = true
                }, label: {
                    Text("Switch")
                })
            }
        }
    }
}
