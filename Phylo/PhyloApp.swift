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
    
    @StateObject var state: StateManager = StateManager()
    
    init() {
        FirebaseApp.configure()
    }

    var body: some Scene {
        WindowGroup {
//            Text("Hello world")
            AuthView().environmentObject(state)
        }
    }
}

#Preview {
    AuthView()
        .environmentObject(StateManager())
}
