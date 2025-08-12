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
    @Published var name: String = ""
    @Published var placement: String = ""
    @Published var type: String = ""
    @Published var sunlight: String = ""
    @Published var wateringInterval: Int = 1
    @Published var images: [String] = []

    @Published var photoSelection: [PhotosPickerItem] = []
    
    var stepperLabel: String {
        wateringInterval == 1 ? "1 day" : "\(wateringInterval) days"
    }
    init(plant: Plant? = nil) {
        if plant != nil {
            let plant = plant!
            self.name = plant.givenName
            self.placement = plant.placement
            self.type = plant.plantType
            self.sunlight = plant.sunlight
            self.wateringInterval = plant.wateringIntervalDays
            self.images = plant.images
        }
    }
    
    func incrementInterval() {
        self.wateringInterval += 1
    }
    
    func decrementInterval() {
        if self.wateringInterval > 1 {
            self.wateringInterval -= 1
        }
    }
    
    func save() {
        guard let store = store else {
            print("Store is nil!")
            return
        }
        store.addPlant(plant: Plant(id: -1, plantType: type, givenName: name, placement: placement, wateringIntervalDays: wateringInterval, sunlight: sunlight, images: images))
    }
    
    func loadImages() async {
        var images: [URL] = []
        do {
            for item in self.photoSelection {
                if let item = try? await item.loadTransferable(type: URL.self) {
                    images.append(item)
                } else if let data = try? await item.loadTransferable(type: Data.self) {
                    let fileExtension = item.supportedContentTypes.first?.preferredFilenameExtension ?? "jpg"
                    let tempDir = FileManager.default.temporaryDirectory
                    let fileName = "\(UUID().uuidString).\(fileExtension)"
                    let fileURL = tempDir.appendingPathComponent(fileName)
                    
                    try data.write(to: fileURL)
                    images.append(fileURL)
                }
            }
        } catch {
            print("Error: \(error.localizedDescription)")
        }
        
        for image in images {
            self.images.append(image.absoluteString)
        }
        print(self.images)
    }
}
