//
//  Plantnet.swift
//  Phylo
//
//  Created by Sasha  on 23/08/2025.
//
import SwiftUI
import PhotosUI

struct PlantNetView: View {
    @ObservedObject private var vm = PlantNetVM()

    var body: some View {
        VStack {
            PhotosPicker(selection: $vm.selectedPicture, matching: .images, photoLibrary: .shared()) {
                if let image = vm.image {
                    image
                        .resizable()
                        .scaledToFit()
                } else {
                    Text("Select a picture")
                }
            }.onChange(of: vm.selectedPicture) { _ in
                Task {
                    await vm.loadImage()
                }
            }
            
            if vm.image != nil {
                Button("Detect") {
                    if let url = vm.imageURL {
                        vm.getPlant(imageURL: url)
                    }
                }.buttonStyle(.borderless)
            }
            if !vm.gbifURL.isEmpty {
                Text("\($vm.scientificName.wrappedValue), commonly known as \($vm.commonName.wrappedValue)")
                Link("Click for more information", destination: URL(string: $vm.gbifURL.wrappedValue)!)
            }
            
            Spacer()
        }
    }
}


#Preview {
    PlantNetView()
}
