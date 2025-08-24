//
//  PlantPictureList.swift
//  Phylo
//
//  Created by Sasha  on 10/08/2025.
//

import SwiftUI

struct PlantPictureList: View {
    @Binding var images: [String]
    
    var body: some View {
        if images.isEmpty {
            Text("No images")
        } else {
            List(images.indices, id: \.self) { image_index in
                HStack {
                    AsyncImage(url: URL(string: images[image_index])) { result in
                        result.image?
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                    }
                    Button {
                        moveUp(index: image_index)
                    } label: {
                        Image(systemName: "chevron.up")
                    }.buttonStyle(.borderless)
                        .padding()
                        .disabled(image_index == 0)
                    
                    Button {
                        moveDown(index: image_index)
                    } label: {
                        Image(systemName: "chevron.down")
                    }.buttonStyle(.borderless)
                        .padding()
                        .disabled(image_index == images.count - 1)
                    Button(role: .destructive) {
                        remove(index: image_index)
                    } label: {
                        Image(systemName: "minus.circle")
                    }.buttonStyle(.borderless).padding()
                }
            }
        }
    }
    
    func moveUp(index: Int){
        if index > 0 {
            let temp = images[index - 1]
            images[index-1] = images[index]
            images[index] = temp
        }
    }
    
    func moveDown(index: Int) {
        if index < images.count - 1 {
            let temp = images[index + 1]
            images[index + 1] = images[index]
            images[index] = temp
        }
    }
    
    func remove(index: Int) {
        if images.count >= 0 && index < images.count {
            print("Removing image \(index)")
            images.remove(at: index)
        }
    }
}

#Preview {
    struct Preview: View {
        @State var plant = Plant.testPlant()
        var body: some View {
            NavigationView {
                PlantPictureList(images: $plant.images)
            }
        }
    }
    
    return Preview()
}


