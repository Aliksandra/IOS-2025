//
//  Plant.swift
//  Phylo
//
//  Created by Sasha  on 01/08/2025.
//

import SwiftUI

struct Plant: Hashable, Codable, Identifiable {
    var id: Int
    var plantType: String
    var givenName: String
    var placement: String
    var wateringIntervalDays: Int
    var sunlight: String
    var images: [String]
        
    static func emptyPlant() -> Plant {
        return Plant(id: -1, plantType: "", givenName: "", placement: "", wateringIntervalDays: 1, sunlight: "", images: [])
    }
}
