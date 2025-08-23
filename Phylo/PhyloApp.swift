//
//  PhyloApp.swift
//  Phylo
//
//  Created by Sasha  on 09/07/2025.
//

import SwiftUI
import FirebaseCore
import Firebase
import FirebaseAuth
import FirebaseFirestore


@main
struct PhyloApp: App {
    @StateObject var store: PlantStore = PlantStore()
    
    @State private var userLoggedIn = false
    
    init() {
        FirebaseApp.configure()
    }

    var body: some Scene {
        WindowGroup {
//            PlantNetView()
            NavigationStack {
                if userLoggedIn {
                    PlantList()
                } else {
                    AuthView()
                }
            }
            .environmentObject(store)
            .onAppear {
                Auth.auth().addStateDidChangeListener { auth, user in
                    if user != nil {
                        userLoggedIn.toggle()
                    }
                }
            }
        }
    }
}
