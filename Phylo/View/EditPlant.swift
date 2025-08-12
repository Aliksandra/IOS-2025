//
//  EditPlant.swift
//  Phylo
//
//  Created by Sasha  on 09/08/2025.
//

import Foundation
import SwiftUI

struct EditPlant: View {
    @Environment(\.dismiss) private var dismiss

    @Binding var plant: Plant
    
    @State private var editName: String
    @State private var editPlacement: String
    @State private var editType: String
    @State private var editSunlight: String
    @State private var editWatering: Int
    @State private var editImages: [String]
    
    init(plant: Binding<Plant>) {
        self._plant = plant
        self._editName = State(initialValue: plant.wrappedValue.givenName)
        self._editPlacement = State(initialValue: plant.wrappedValue.placement)
        self._editType = State(initialValue: plant.wrappedValue.plantType)
        self._editSunlight = State(initialValue: plant.wrappedValue.sunlight)
        self._editWatering = State(initialValue: plant.wrappedValue.wateringIntervalDays)
        self._editImages = State(initialValue: plant.wrappedValue.images)
    }
    
    var body: some View {
        Form {
            Section("Name") {
                TextField("Name", text: $editName)
            }
            Section("Type") {
                TextField("Type", text: $editType)
            }
            Section("Placement") {
                TextField("Placement", text: $editPlacement)
            }
            Section("Sunlight") {
                TextField("Sunlight", text: $editSunlight)
            }
            Section("Watering interval") {
                Stepper {
                    Text("\(editWatering) day(s)")
                } onIncrement: {
                    editWatering += 1
                } onDecrement: {
                    if (editWatering > 1) {
                        editWatering -= 1
                    }
                }
            }
            Section("Pictures") {
                Button {
                    
                } label: {
                    Text("Add picture")
                }.buttonStyle(.borderless)
                PlantPictureList(images: $editImages)
            }
        }.navigationTitle(Text("Editing \(plant.givenName)"))
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        save()
                        dismiss()
                    }
                }
            }
    }
    
    func save() {
        plant.givenName = editName
        plant.plantType = editType
        plant.placement = editPlacement
        plant.sunlight = editSunlight
        plant.wateringIntervalDays = editWatering
        plant.images = editImages
    }
}


#Preview {
    struct Preview: View {
        @State var plant = plants[0]
        var body: some View {
            NavigationView {
                EditPlant(plant: $plant)
            }
        }
    }
        
    return Preview()
}
