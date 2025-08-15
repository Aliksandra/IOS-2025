//
//  AddPlant.swift
//  Phylo
//
//  Created by Sasha  on 15/08/2025.
//

import SwiftUI
import PhotosUI
import Foundation

struct AddPlant: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var store: PlantStore
    @ObservedObject private var vm: AddPlantVM = AddPlantVM()
    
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
                Text("Pictures can't be added on iOS versions below 17")
            }
        }.onAppear {
            print(store)
            self.vm.store = store
        }.navigationTitle(Text("Add a plant"))
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        vm.save()
                        dismiss()
                    }.buttonStyle(.borderless)
                }
            }
    }
}

#Preview {
    struct Preview: View {
        var body: some View {
            NavigationView {
                AddPlant()
            }
        }
    }
    
    return Preview().environmentObject(PlantStore())
}
