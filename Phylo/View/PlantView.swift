//
//  PlantView.swift
//  Phylo
//
//  Created by Sasha  on 01/08/2025.
//

import Foundation
import SwiftUI

struct PlantView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var store: PlantStore
    @ObservedObject private var vm: PlantViewVM
    
    init(plant: Binding<Plant>) {
        self._vm = ObservedObject(wrappedValue: PlantViewVM(plant: plant))
    }
    
    var body: some View {
            VStack(alignment: .center) {
                if (vm.images.count > 0) {
                    PlantBackgroundImages(images: $vm.images)
                        .frame(width: 200, height: 200)
                }
                Text(vm.name)
                Text(vm.placement)
                Text(vm.wateringLabel)
                Text(vm.lastWateredLabel)
                
                Spacer()
                Button("Watered!") {
                    vm.watered()
                }.buttonStyle(.borderless)
                    .padding()
                Button("Delete", role: .destructive) {
                    vm.deletePlant()
                    dismiss()
                }.buttonStyle(.borderless)
                    .padding()
            }
            .navigationBarTitle(Text(vm.name))
            .toolbar {
                NavigationLink {
                    AddEditPlant(plant: $vm.plant)
                } label: {
                    Text("Edit")
                }
            }
            .onAppear {
                vm.store = store
            }
            
            Spacer()
    }
}

#Preview {
    struct Preview: View {
        @State var plant = Plant.testPlant()
        var body: some View {
            NavigationView {
                PlantView(plant: $plant)
            }
        }
    }
    
    return Preview().environmentObject(PlantStore())
}
