//
//  PlantView.swift
//  Phylo
//
//  Created by Sasha  on 01/08/2025.
//

import Foundation
import SwiftUI

struct PlantView: View {
    @EnvironmentObject private var state: PlantStore
    @Binding var plant: Plant
    var body: some View {
            VStack(alignment: .center) {
                if (plant.images.count > 0) {
                    PlantBackgroundImages(plant: $plant)
                        .frame(width: 200, height: 200)
                }
                Text(plant.givenName)
                Text(plant.placement)
                Text("Needs water every \(plant.wateringIntervalDays) days")
                
            }
            .navigationBarTitle(Text(plant.givenName))
            .toolbar {
                NavigationLink {
                    EditPlant(plant: $plant)
                } label: {
                    Text("Edit")
                }
            }
            Spacer()
    }
}

#Preview {
    struct Preview: View {
        @State var plant = plants[0]
        var body: some View {
            NavigationView {
                PlantView(plant: $plant)
            }
        }
    }
    
    return Preview().environmentObject(PlantStore())
}
