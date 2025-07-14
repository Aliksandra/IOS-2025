//
//  Connection.swift
//  Phylo
//
//  Created by Sasha  on 09/07/2025.
//

import Foundation
import FirebaseFirestore

class Service {
    private let db = Firestore.firestore()
    private let collection = "plants"
    
    // add a plant
    // TODO: add check if plant already in the "library"
    func add(item: PetPlant, completion: @escaping (Error?) -> Void){
        do {
            _ = try db.collection(collection).addDocument(from: item, completion: completion)
        } catch {
            completion(error)
        }
    }
    
    // get all plants
    func getAll(completion: @escaping ([PetPlant]) -> Void) {
        db.collection(collection).order(by: "asc").getDocuments{ snapshot, error in
            if let error = error {
                print("Get error:", error)
                completion([])
                return
            }
            
            let items = snapshot?.documents.compactMap{
                try? $0.data(as: PetPlant.self)
            } ?? []
            completion(items)
        }
    }
    
    // update plant
    func update(item: PetPlant, completion: @escaping (Error?)->Void){
        guard let id = item.id else {return}
        
        do {
            try db.collection(collection).document(id).setData(from: item, merge: true, completion: completion)
        } catch {
            completion(error)
        }
    }
    
    func delete (item: PetPlant, completion: @escaping (Error?) -> Void){
        guard let id = item.id else {return}
        db.collection(collection).document(id).delete(completion: completion)
    }
    
    
    
}
