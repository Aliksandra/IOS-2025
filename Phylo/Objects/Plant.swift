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
    var lastWatered: Double // epoch
        
    static func emptyPlant() -> Plant {
        return Plant(id: "-1", plantType: "", givenName: "", placement: "", wateringIntervalDays: 1, sunlight: "", images: [
    "https://firebasestorage.googleapis.com:443/v0/b/phylo-cbda4.firebasestorage.app/o/ADLmdGZgLi7j6XKhZIfq%2F1A16DECB-8751-4FF6-8C67-34EC2D67ABE3.jpeg?alt=media&token=259c5287-944d-41fb-8c91-c18f4b07e3d2",
    "https://firebasestorage.googleapis.com:443/v0/b/phylo-cbda4.firebasestorage.app/o/ADLmdGZgLi7j6XKhZIfq%2F19007288-5F9C-429B-8835-C38C5974BFD9.jpeg?alt=media&token=35933c76-b786-4e2a-849d-d5db02b1dccc"],
                     lastWatered: Date.now.timeIntervalSince1970)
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
        images: [
            "https://firebasestorage.googleapis.com:443/v0/b/phylo-cbda4.firebasestorage.app/o/ADLmdGZgLi7j6XKhZIfq%2F1A16DECB-8751-4FF6-8C67-34EC2D67ABE3.jpeg?alt=media&token=259c5287-944d-41fb-8c91-c18f4b07e3d2",
            "https://firebasestorage.googleapis.com:443/v0/b/phylo-cbda4.firebasestorage.app/o/ADLmdGZgLi7j6XKhZIfq%2F19007288-5F9C-429B-8835-C38C5974BFD9.jpeg?alt=media&token=35933c76-b786-4e2a-849d-d5db02b1dccc"
        ],
        lastWatered: Date.now.timeIntervalSince1970
      )
    }
#endif
}
