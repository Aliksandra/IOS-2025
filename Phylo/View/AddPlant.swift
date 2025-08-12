//
//  EditPlant.swift
//  Phylo
//
//  Created by Sasha  on 09/08/2025.
//

import Foundation
import SwiftUI
import PhotosUI

struct AddPlant: View {
    @EnvironmentObject private var store: PlantStore
    @Environment(\.dismiss) private var dismiss
    
    @State private var name: String = ""
    @State private var placement: String = ""
    @State private var type: String = ""
    @State private var sunlight: String = ""
    @State private var wateringInterval: Int = 1
    @State private var images: [String] = []
    @State private var photoSelection: PhotosPickerItem? = nil
    @State private var showPicker: Bool = false
    
    var body: some View {
        Text("foo")
    }
}



#Preview {
    struct Preview: View {
        @State var plant = plants[0]
        var body: some View {
            NavigationView {
                AddPlant()
            }
        }
    }
    
    struct Foo: View {
        @State private var photoSelection: [PhotosPickerItem] = []
        var body: some View {
            
            Text("\($photoSelection.wrappedValue.count)")
        }
    }

        
    return Foo()
}
