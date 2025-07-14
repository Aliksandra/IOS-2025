//
//  AddView.swift
//  Phylo
//
//  Created by Sasha  on 14/07/2025.
//

import Foundation
import SwiftUI

struct AddView: View {
    @Environment(\.dismiss) var dismiss
    @State private var plantType = ""
    @State private var sunlight = "Medium"
    @State private var wateringRegularity = 0
    @State private var givenName = ""
    @State private var placement = ""
    var onSave: (String, String, Int, String, String) -> Void

    let sunlightOptions = ["Low", "Medium", "High"]


    var body: some View {
        NavigationView {
            Form {
                TextField("Plant type", text: $plantType)
                TextField("Nickname", text: $givenName)
                Stepper("Watering ", value: $wateringRegularity, in: 1...30)
                Picker("Sunlight", selection: $sunlight) {
                                    ForEach(sunlightOptions, id: \.self) {
                                        Text($0)
                                    }
                            }
                TextField("Placement description", text: $placement)
            }
            .navigationTitle("New Plant")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        onSave(plantType, givenName, wateringRegularity, sunlight, placement)
                        dismiss()
                    }.disabled(givenName.isEmpty || plantType.isEmpty)
                }
            }
        }
    }
}

