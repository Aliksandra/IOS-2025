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
                    
                    UNUserNotificationCenter.current().removeAllPendingNotificationRequests()
                    self.userPlants.forEach { plant in
                        UNUserNotificationCenter.current().getPendingNotificationRequests { requests in
                            var ids: [String] = []
                            for request in requests {
                                ids.append(request.identifier as String)
                            }
                            
                            if ids.firstIndex(of: plant.id!) == nil {
                                let content = UNMutableNotificationContent()
                                content.title = "Water your plant!"
                                content.subtitle = "Plant \(plant.givenName) at \(plant.placement) needs water!"
                                content.sound = UNNotificationSound.default
                                
                                let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 60, repeats: true)
                                let request = UNNotificationRequest(identifier: plant.id!, content: content, trigger: trigger)
                                
                                print("registered notification for \(plant.givenName)")
                                UNUserNotificationCenter.current().add(request)
                            }
                        }
                    }
                }
            }
        }
    }
    
    
    func addPlant(plant: Plant)  {
        let storage = Storage.storage()
        let storageRef = storage.reference()

        print("Adding a plant: \(plant)")
        do {
            let plantRef = try db.collection("users").document(Auth.auth().currentUser!.uid).collection("plants").addDocument(from: plant)
            let folder = plantRef.documentID
            
            var uploadedURLs: [String] = []
            let dispatchGroup = DispatchGroup()
            
            for image in plant.images {
                dispatchGroup.enter()
                
                let nameExtension = image.components(separatedBy: "/").last!
                
                let localFile = URL(string: image)!
                
                let fileRef = storageRef.child("\(folder)/\(nameExtension)")
                
                let uploadTask = fileRef.putFile(from: localFile, metadata: nil) { metadata, error in
                    guard let metadata = metadata else {
                        print("Some error occured with metadata: \(error)")
                        dispatchGroup.leave()
                        return
                    }
                    
                    fileRef.downloadURL { url, error in
                        if let url = url {
                            uploadedURLs.append(url.absoluteString)
                        }
                        dispatchGroup.leave()
                        
                    }
                }
            }
            
            dispatchGroup.notify(queue: .main) {
                plantRef.updateData(["images": uploadedURLs])
            }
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
        
        db.collection("users").document(Auth.auth().currentUser!.uid).collection("plants").document(id).delete { error in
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
            try db.collection("users").document(Auth.auth().currentUser!.uid).collection("plants").document(id).setData(from: plant)
        } catch {
            print("Error updating plant: \(error)")
        }
    }
}

