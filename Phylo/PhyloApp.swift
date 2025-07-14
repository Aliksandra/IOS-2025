//
//  PhyloApp.swift
//  Phylo
//
//  Created by Sasha  on 09/07/2025.
//

import SwiftUI
import FirebaseCore


@main
struct PhyloApp: App {
    init() {
        FirebaseApp.configure()
    }

    var body: some Scene {
        WindowGroup {
            PlantsView()
        }
    }
}
