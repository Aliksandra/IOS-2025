//
//  PlantBackgroundImage.swift
//  Phylo
//
//  Created by Sasha  on 01/08/2025.
//

import Foundation
import SwiftUI

struct PlantBackgroundImages: View {
    @Binding var plant: Plant
    @State private var imageIndex = 0
    
    var body: some View {
        HStack {
            Button {
                imageIndex = (imageIndex - 1 + plant.images.count) % plant.images.count
            } label: {
                Image(systemName: "arrow.left.circle")
            }
            AsyncImage(url: URL(string: plant.images[imageIndex])){ result in
                result.image?
                    .resizable()
                    .aspectRatio(contentMode: .fit)
            }
            Button {
                imageIndex = (imageIndex + 1) % plant.images.count

            } label: {
                Image(systemName: "arrow.right.circle")
            }
        }
//        AsyncImage(url: url) { result in
//            result.image?
//                .resizable()
//                .aspectRatio(contentMode: .fill)
//                .frame(minWidth: 0, maxWidth: .infinity)
//        }
    }
}

#Preview {
    struct Preview: View {
        @State var plant: Plant = plants[0]
        
        var body: some View {
            PlantBackgroundImages(plant: $plant)
        }
    }
    
    return Preview()
}
