//
//  PlantStore.swift
//  Phylo
//
//  Created by Sasha  on 09/08/2025.
//

import FirebaseFirestore
import Firebase

class PlantStore: ObservableObject {
    private var db = Firestore.firestore()
    @Published var userPlants: [Plant] = []
    
    func getPlants() {
        do {
            let ref = db.collection("plants")
            //            let ref = db.collection("users").document("RzKQ57jQSsUt3x6BK0jP9nV2h702").collection("plants")
            
            ref.getDocuments { snap, error in
                if let error = error {
                    print("Error: \(error.localizedDescription)")
                }
                
                if let snap = snap {
                    
                    self.userPlants = snap.documents.map { document in
                        do {
                            return try document.data(as: Plant.self)
                        } catch {
                            print(error)
                        }
                        return Plant.emptyPlant()
                    }
                }
            }
        }
    }
    
    func addPlant(plant: Plant)  {
        print("Adding a plant: \(plant)")
        do {
            let out = try  db.collection("plants").addDocument(from: plant)
            print("out: \(out)")
        } catch {
            print("Error adding a plant: \(error)")
        }
    }
    
    func deletePlant(plant: Plant) {
        print("deleting plant \(plant)")
        guard let id = plant.id else {
            print("No such plant to delete")
            return
        }
        
        db.collection("plants").document(id).delete { error in
            if error != nil {
                print("Error deleting plant: \(error!)")
            }
        }
    }
    
    func updatePlant(plant: Plant) {
        print("Updating the plant")
        guard let id = plant.id else {
            print("no such plant to update")
            return
        }
        
        do {
            try db.collection("plants").document(id).setData(from: plant)
        } catch {
            print("Error updating plant: \(error)")
        }
    }
}

