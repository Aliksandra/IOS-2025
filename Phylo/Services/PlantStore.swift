//
//  PlantStore.swift
//  Phylo
//
//  Created by Sasha  on 09/08/2025.
//

import FirebaseFirestore
import FirebaseCore
import FirebaseStorage
import FirebaseAuth

class PlantStore: ObservableObject {
    private var db = Firestore.firestore()
    @Published var userPlants: [Plant] = []
    
    func getPlants() {
        userPlants.removeAll()
        do {
            let ref = db.collection("users").document(Auth.auth().currentUser!.uid).collection("plants")
            
            ref.getDocuments { snap, error in
                if let error = error {
                    print("Error: \(error.localizedDescription)")
                }
                
                if let snap = snap {
                    for document in snap.documents {
                        do {
                            self.userPlants.append(try document.data(as: Plant.self))
                        } catch {
                            print("Couldn't parse to plant: \(error)")
                        }
                    }
                    
                    // set up notifications for each plant
                    UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { success, error in
                        if let error {
                            print(error.localizedDescription)
                        }
                    }
                    
//                    UNUserNotificationCenter.current().removeAllPendingNotificationRequests()
                    self.userPlants.forEach { plant in
                        UNUserNotificationCenter.current().getPendingNotificationRequests { requests in
                            var ids: [String] = []
                            for request in requests {
                                ids.append(request.identifier as String)
                            }
                            
                            if ids.firstIndex(of: plant.id!) == nil {
                                let request = self.getNotificationRequest(plant: plant)
                                UNUserNotificationCenter.current().add(request)
                            }
                        }
                    }
                }
            }
        }
    }
    
    
    func addPlant(plant: Plant)  {
        var plant = plant

        do {
            let images = plant.images
            plant.images = []
            
            try db.collection("users").document(Auth.auth().currentUser!.uid).collection("plants").addDocument(from: plant)
            plant.images = images
            updatePlant(plant: plant)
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
        
        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: [plant.id!])
        
        db.collection("users").document(Auth.auth().currentUser!.uid).collection("plants").document(id).delete { error in
            if error != nil {
                print("Error deleting plant: \(error!)")
            }
        }
    }
    
    func updatePlant(plant: Plant) {
        var plant = plant
        guard let id = plant.id else {
            return
        }
        
        let images = plant.images
        plant.images = []
                
        do {
            let plantDoc = db.collection("users").document(Auth.auth().currentUser!.uid).collection("plants").document(id)
            
            plantDoc.getDocument() { snap, error in
                if let error = error {
                    print("Error in fetching the document: \(plantDoc)")
                    return
                }
                
                if (snap?.data()?["wateringInterval"] as? Int) != plant.wateringIntervalDays {
                    // update notification for the plant
                    UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: [plant.id!])
                    let request = self.getNotificationRequest(plant: plant)
                    
                    UNUserNotificationCenter.current().add(request)
                }
            }
            
            try plantDoc.setData(from: plant)
            
            plant.images = images
            uploadImagesToStorage(plant: plant)
        } catch {
            print("Error updating plant: \(error)")
        }
    }
    
    private func uploadImagesToStorage(plant: Plant) {
        let dispatchGroup = DispatchGroup()
        let storage = Storage.storage()
        let storageRef = storage.reference()
        
        var images = [String]()
        var plant = plant

        for url in plant.images {
            dispatchGroup.enter()
            if url.starts(with: "https") {
                images.append(url)
                dispatchGroup.leave()
            } else {
                let nameExtension = url.components(separatedBy: "/").last!
                let localFile = URL(string: url)!
                let fileRef = storageRef.child("\(plant.id!)/\(nameExtension)")
                
                let _ = fileRef.putFile(from: localFile, metadata: nil) { metadata, error in
                    guard metadata != nil else {
                        print("Some error occured with metadata: \(error!.localizedDescription)")
                        dispatchGroup.leave()
                        return
                    }
                    
                    fileRef.downloadURL { url, error in
                        if let url = url {
                            images.append(url.absoluteString)
                        }
                        dispatchGroup.leave()
                    }
                }
            }
        }
        
        dispatchGroup.notify(queue: .main) {
            do {
                plant.images = images
                try self.db.collection("users").document(Auth.auth().currentUser!.uid).collection("plants").document(plant.id!).setData(from: plant)
            } catch {
                print("Error saving plant")
            }
        }
    }
    
    func watered(plant: Plant) {
        if let plantIndex = self.userPlants.firstIndex(of: plant) {
            self.userPlants[plantIndex].lastWatered = plant.lastWatered
            db.collection("users").document(Auth.auth().currentUser!.uid).collection("plants").document(plant.id!).updateData(["lastWatered": plant.lastWatered])
        }
    }
    
    private func getNotificationRequest(plant: Plant) -> UNNotificationRequest {
        let content = UNMutableNotificationContent()
        content.title = "Water your plant!"
        content.subtitle = "Plant \(plant.givenName) at \(plant.placement) needs water!"
        content.sound = UNNotificationSound.default
        
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: Double(plant.wateringIntervalDays) * 24 * 60 * 60, repeats: true)
        return UNNotificationRequest(identifier: plant.id!, content: content, trigger: trigger)
    }
}
