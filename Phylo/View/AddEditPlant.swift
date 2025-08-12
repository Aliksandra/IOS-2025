//
//  AddEditPlant.swift
//  Phylo
//
//  Created by Sasha  on 12/08/2025.
//

import SwiftUI
import PhotosUI

struct AddEditPlant: View {
    @EnvironmentObject private var store: PlantStore
    @Environment(\.dismiss) private var dismiss
    @ObservedObject private var vm: AddEditPlantVM
    
    init() {
        self.vm = AddEditPlantVM()
    }
    
    init(plant: Plant) {
        self.vm = AddEditPlantVM(plant: plant)
    }
    
    var body: some View {
        Form {
            Section("Name") {
                TextField("Name", text: $vm.name)
            }
            Section("Type") {
                TextField("Type", text: $vm.type)
            }
            Section("Placement") {
                TextField("Placement", text: $vm.placement)
            }
            Section("Sunlight") {
                TextField("Sunlight", text: $vm.sunlight)
            }
            Section("Watering interval") {
                Stepper {
                    Text(vm.stepperLabel)
                } onIncrement: {
                    vm.incrementInterval()
                } onDecrement: {
                    vm.decrementInterval()
                }
            }
            if #available(iOS 17.0, *) {
                Section("Pictures") {
                    PhotosPicker(selection: $vm.photoSelection,
                                 matching: .images,
                                 photoLibrary: .shared()) {
                        Text("Add picture")
                    }
                    PlantPictureList(images: $vm.images)
                }.onChange(of: vm.photoSelection) {
                    Task {
                        await vm.loadImages()
                    }
                }
            } else {
                // Fallback on earlier versions
            }
        }.navigationTitle(Text("Adding plant"))
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        vm.save()
                        dismiss()
                    }.buttonStyle(.borderless)
                }
            }
            .onAppear {
                self.vm.store = store
            }
    }
}

#Preview {
    struct Preview: View {
        @State var plant = plants[0]
        var body: some View {
            NavigationView {
                AddEditPlant()
                    .environmentObject(PlantStore())
            }
        }
    }
    
    return Preview()
}
