//
//  AddEditPlantVM.swift
//  Phylo
//
//  Created by Sasha  on 12/08/2025.
//

import SwiftUI
import PhotosUI
import Foundation

class AddEditPlantVM: ObservableObject {
    
    public var store: PlantStore? = nil
    @Published var plant: Plant = Plant.emptyPlant()
    
    private var plantBinding: Binding<Plant>? = nil
    private var editing = false

    @Published var photoSelection: [PhotosPickerItem] = []
    @Published var stepperLabel = ""
    @Published var loadingImages: Bool = false
    @Published var images: [String] = []
    
    init() {
        self.editing = false
        self.plantBinding = nil
        calculateLabel()
    }
    
    init(plant: Binding<Plant>) {
        self.plantBinding = plant
        self.plant = plant.wrappedValue
        self.editing = true
        self.images = plant.wrappedValue.images
        calculateLabel()
    }
    
    var lastWateredSelection: Date {
        get { Date(timeIntervalSince1970: plant.lastWatered) }
        set { plant.lastWatered = newValue.timeIntervalSince1970 }
    }
        
    var name: String {
        get { plant.givenName }
        set { plant.givenName = newValue }
    }
    
    var placement: String {
        get { plant.placement }
        set { plant.placement = newValue }
    }
    
    var type: String {
        get { plant.plantType }
        set { plant.plantType = newValue }
    }
    
    var sunlight: String {
        get { plant.sunlight }
        set { plant.sunlight = newValue }
    }
    
    var wateringInterval: Int {
        get { plant.wateringIntervalDays }
        set { plant.wateringIntervalDays = newValue }
    }
            
    var navTitle: String {
        self.plant.id == "-1" ? "Adding a plant" : "Editing \(name)"
    }
    
    private func calculateLabel() {
        if wateringInterval == 1 {
            self.stepperLabel = "1 day"
        } else {
            self.stepperLabel = "\(wateringInterval) days"
        }
    }
    
    func incrementInterval() {
        self.wateringInterval += 1
        calculateLabel()
    }
    
    func decrementInterval() {
        if self.wateringInterval > 1 {
            self.wateringInterval -= 1
            calculateLabel()
        }
    }
    
    func save() {
        guard let store = store else {
            print("Store is nil!")
            return
        }
        print("Saving plant")
        if self.editing {
            print("Edit plant save")
            plantBinding?.wrappedValue.givenName = name
            plantBinding?.wrappedValue.placement = placement
            plantBinding?.wrappedValue.plantType = type
            plantBinding?.wrappedValue.sunlight = sunlight
            plantBinding?.wrappedValue.wateringIntervalDays = wateringInterval
            plantBinding?.wrappedValue.images = self.images
            plantBinding?.wrappedValue.lastWatered = plant.lastWatered
            
            store.updatePlant(plant: plantBinding!.wrappedValue)
        } else {
            store.addPlant(plant: Plant(id: nil, plantType: type, givenName: name, placement: placement, wateringIntervalDays: wateringInterval, sunlight: sunlight, images: images,
                                        lastWatered: plant.lastWatered))
        }
    }
    
    func loadImages() {
        loadingImages = true
        Task {
            var images: [String] = []
            do {
                for item in self.photoSelection {
                    if let item = try? await item.loadTransferable(type: URL.self) {
                        images.append(item.absoluteString)
                    } else if let data = try? await item.loadTransferable(type: Data.self) {
                        let fileExtension = item.supportedContentTypes.first?.preferredFilenameExtension ?? "jpg"
                        let tempDir = FileManager.default.temporaryDirectory
                        let fileName = "\(UUID().uuidString).\(fileExtension)"
                        let fileURL = tempDir.appendingPathComponent(fileName)
                        
                        try data.write(to: fileURL)
                        images.append(fileURL.absoluteString)
                    }
                }
            } catch {
                print("Error: \(error.localizedDescription)")
            }
            
            await MainActor.run {
                if !self.editing {
                    self.images.removeAll()
                }
                self.images.append(contentsOf: images)
                self.loadingImages = false
            }
        }
    }
}
