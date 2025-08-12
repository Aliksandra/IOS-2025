//
//  PetPlant.swift
//  Phylo
//
//  Created by Sasha  on 09/07/2025.
//

import Foundation
import FirebaseFirestore


struct PetPlant: Codable, Identifiable, Hashable {
    @DocumentID var id: String?
    var plantType: String
    var givenName: String
    var placement: String
    var wateringIntervalDays: Int
    var sunlight: String
}
