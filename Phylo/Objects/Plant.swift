//
//  Plant.swift
//  Phylo
//
//  Created by Sasha  on 01/08/2025.
//

import FirebaseFirestore
import SwiftUI

struct Plant: Hashable, Codable, Identifiable {
    @DocumentID var id: String?
    var plantType: String
    var givenName: String
    var placement: String
    var wateringIntervalDays: Int
    var sunlight: String
    var images: [String]
        
    static func emptyPlant() -> Plant {
        return Plant(id: "-1", plantType: "", givenName: "", placement: "", wateringIntervalDays: 1, sunlight: "", images: [])
    }
    
#if DEBUG
    static func testPlant() -> Plant {
      return Plant(
        id: "1",
        plantType: "Plant",
        givenName: "My Lovely Plant",
        placement: "Pavement",
        wateringIntervalDays: 2,
        sunlight: "Optional",
        images: []
      )
    }
#endif
}
