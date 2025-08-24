//
//  PlantNetVM.swift
//  Phylo
//
//  Created by Sasha  on 23/08/2025.
//

import SwiftUI
import PhotosUI
import Alamofire

class PlantNetVM: ObservableObject {
    
    private let endpoint = "https://my-api.plantnet.org/v2/identify/all?api-key=2b10ZaC0QcLJs7IBFOxZpfFO"
    
    @Published var selectedPicture: PhotosPickerItem? = nil
    @Published var image: Image? = nil
    @Published var imageURL: URL? = nil
    @Published var scientificName = ""
    @Published var commonName = ""
    @Published var gbifURL = ""
    @Published var loading: Bool = false
    
    func getPlant(imageURL: URL) {
        loading = true
        AF.upload( multipartFormData: { multipartFormData in
            if let imageData = try? Data(contentsOf: imageURL) {
                multipartFormData.append(imageData, withName: "images", fileName: imageURL.lastPathComponent, mimeType: "image/jpeg")
            }
        }, to: endpoint, method: .post)
        .responseJSON { response in
            switch response.result {
            case .success(let value):
                let valueData = value as! [String: Any]
                let results = valueData["results"] as! [[String: Any]]
                let bestResult = results[0]
                
                let gbif = (bestResult["gbif"] as! [String: Any])["id"] as! String?
                                
                if let gbif = gbif {
                    self.gbifURL = "https://www.gbif.org/species/\(gbif)"
                }
                
                let species = bestResult["species"] as! [String: Any]
                let commonName = (species["commonNames"] as! [String]).first
                self.commonName = commonName ?? ""
                
                self.scientificName = species["scientificNameWithoutAuthor"] as! String
                
                self.loading = false
            case .failure(let error):
                print("Error \(error)")
            }
        }
    }


    func loadImage() async {
        guard let picture = selectedPicture else {
            image = nil
            return
        }
        
        do {
            if let data = try await picture.loadTransferable(type: Data.self) {
                let fileExtension = picture.supportedContentTypes.first?.preferredFilenameExtension ?? "jpg"
                let tempDir = FileManager.default.temporaryDirectory
                let fileName = "\(UUID().uuidString).\(fileExtension)"
                let fileURL = tempDir.appendingPathComponent(fileName)
                
                try data.write(to: fileURL)
                
                await MainActor.run {
                    self.gbifURL = ""
                    self.imageURL = fileURL
                    self.image = Image(uiImage: UIImage(data: data) ?? UIImage())
                }
            }
        } catch {
            print("Error loading image: \(error)")
        }
    }
}
