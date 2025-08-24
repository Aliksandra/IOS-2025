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
    @StateObject private var vm: AddEditPlantVM
    @State private var photoSelection: [PhotosPickerItem] = []
    
    init() {
        _vm = StateObject(wrappedValue: AddEditPlantVM())
    }
    
    init(plant: Binding<Plant>) {
        _vm = StateObject(wrappedValue: AddEditPlantVM(plant: plant))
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
            Section("Last watered") {
                DatePicker("Last watered", selection: $vm.lastWateredSelection)
            }
            Section("Pictures") {
                PhotosPicker(selection: $vm.photoSelection,
                             maxSelectionCount: 5,
                             matching: .images,
                             photoLibrary: .shared()) {
                    Text("Add picture")
                }
                PlantPictureList(images: $vm.images)
                
                if vm.loadingImages {
                    ProgressView()
                }
            }.onChange(of: vm.photoSelection) { _ in
                vm.loadImages()
            }
        }.onAppear {
            self.vm.store = store
        }.navigationTitle(Text(vm.navTitle))
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        vm.save()
                        Task {
                            
                        }
                        dismiss()
                    }.buttonStyle(.borderless)
                }
            }
    }
}

#Preview {
    struct AddPlant: View {
        @State var plant = Plant.testPlant()
        var body: some View {
            NavigationView {
                AddEditPlant()
                    .environmentObject(PlantStore())
            }
        }
    }
    
    struct EditPlant: View {
        @State var plant = Plant.testPlant()
        var body: some View {
            NavigationView {
                AddEditPlant(plant: $plant)
                    .environmentObject(PlantStore())
            }
        }
    }
    
    return EditPlant()
}
