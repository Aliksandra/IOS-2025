//
//  PlantBackgroundImage.swift
//  Phylo
//
//  Created by Sasha  on 01/08/2025.
//

import Foundation
import SwiftUI

struct PlantBackgroundImages: View {
    @Binding var images: [String]
    @State private var imageIndex = 0
    
    var body: some View {
        HStack {
            Button {
                if (imageIndex - 1 > 0) {
                    imageIndex -= 1
                } else {
                    imageIndex = images.count - 1
                }
            } label: {
                Image(systemName: "arrow.left.circle")
            }.disabled(images.isEmpty || imageIndex - 1 == images.count)
            AsyncImage(url: URL(string: images[imageIndex])){ result in
                result.image?
                    .resizable()
                    .aspectRatio(contentMode: .fit)
            }
            Button {
                if (imageIndex + 1 < images.count) {
                    imageIndex += 1
                } else {
                    imageIndex = 0
                }
            } label: {
                Image(systemName: "arrow.right.circle")
            }.disabled(images.isEmpty || imageIndex + 1 == images.count)
        }//        AsyncImage(url: url) { result in
//            result.image?
//                .resizable()
//                .aspectRatio(contentMode: .fill)
//                .frame(minWidth: 0, maxWidth: .infinity)
//        }
    }
}

#Preview {
    struct Preview: View {
        @State var plant: Plant = Plant.testPlant()
        
        var body: some View {
            PlantBackgroundImages(images: $plant.images)
        }
    }
    
    return Preview()
}
