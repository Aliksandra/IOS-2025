//
//  PhyloViewModel.swift
//  Phylo
//
//  Created by Sasha  on 14/07/2025.
//

import Foundation

class PhyloViewModel: ObservableObject {
    @Published var plants: [PetPlant] = []
    private let service = Service()

    func load() {
        service.getAll { [weak self] items in
            DispatchQueue.main.async {
                self?.plants = items
            }
        }
    }

    func add(plantType: String, givenName: String, wateringIntervalDays: Int, sunlight: String, placement: String) {
            let newItem = PetPlant(
            plantType: plantType,
            givenName: givenName,
            placement: placement,
            wateringIntervalDays: wateringIntervalDays,
            sunlight: sunlight
        )
        service.add(item: newItem) { [weak self] _ in
            self?.load()
        }
    }

    func update(item: PetPlant) {
        service.update(item: item) { [weak self] _ in
            self?.load()
        }
    }

    func delete(at offsets: IndexSet) {
        offsets.forEach { index in
            let item = plants[index]
            service.delete(item: item) { [weak self] _ in
                self?.load()
            }
        }
    }
}

