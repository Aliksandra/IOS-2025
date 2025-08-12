//
//  PlantManager.swift
//  Phylo
//
//  Created by Sasha  on 02/08/2025.
//

import Foundation
import FirebaseAuth
import FirebaseFirestore

class StateManager: ObservableObject {
    
    @Published var loggedIn: Bool = false
    @Published var user: User? = nil
    
    func getPlants(user_uid: String) {
        let db = Firestore.firestore()
        
        let plants = db.collection("users").document(user_uid).collection("plants")
        
        plants.getDocuments() { (query, error) in
            if let error = error {
                print("Error: \(error)")
            } else {
                for document in query!.documents {
                    do {
                        try print(document.data(as: Plant.self))
                    } catch {
                        print("\(error)")
                    }
                }
            }
        }
    }
    
    func getCurrentUserPlants() -> [Plant] {
        return plants
    }
    
    func logout() {
        do {
            try Auth.auth().signOut()
            loggedIn = false
        }
        catch {
            print("Error \(error)")
        }
    }
    
    func signUp(email: String, password: String) {
        Auth.auth().createUser(withEmail: email, password: password) { result, error in
            if let error = error {
                return
            }
            self.user = result?.user
            self.loggedIn = true
        }
    }
    
    func signIn(email: String, password: String) {
        Auth.auth().signIn(withEmail: email, password: password) { result, error in
            if let error = error {
                return
            }
            self.user = result?.user
            self.loggedIn = true
        }
    }
}
