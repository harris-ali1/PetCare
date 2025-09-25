//
//  PetData.swift
//  PetCare
//
//  Created by Harris Adnan on 9/25/25.
//


import Foundation

@MainActor
class PetData: ObservableObject {
    @Published var items: [PetItem] = []

    private let dataFileURL: URL

    var favorites: [PetItem] {
        items.filter { $0.isFavorite }
    }

    init() {
        do {
            let documentsDirectory = try FileManager.default.url(
                for: .documentDirectory,
                in: .userDomainMask,
                appropriateFor: nil,
                create: false
            )
            dataFileURL = documentsDirectory.appendingPathComponent("pets.json")
        } catch {
            fatalError("Could not find documents directory: \(error.localizedDescription)")
        }

        load()
    }

    func toggleFavorite(for item: PetItem) {
        if let index = items.firstIndex(where: { $0.id == item.id }) {
            items[index].isFavorite.toggle()
            save()
        }
    }

    func save() {
        do {
            let encoder = JSONEncoder()
            encoder.outputFormatting = .prettyPrinted
            let data = try encoder.encode(items)
            try data.write(to: dataFileURL, options: .atomic)
        } catch {
            print("Error saving data: \(error.localizedDescription)")
        }
    }

    func load() {
        guard FileManager.default.fileExists(atPath: dataFileURL.path) else {
            print("No file found. Loading sample pets.")
            self.items = sampleData
            save()
            return
        }

        do {
            let data = try Data(contentsOf: dataFileURL)
            self.items = try JSONDecoder().decode([PetItem].self, from: data)
        } catch {
            print("Error loading data: \(error.localizedDescription)")
            self.items = sampleData
        }
    }

    private let sampleData: [PetItem] = [
        PetItem(id: "1", name: "Dog", species: "Canis familiaris", description: "Loyal and playful companion, known as 'man's best friend.'", imageName: "pawprint.fill"),
        PetItem(id: "2", name: "Cat", species: "Felis catus", description: "Independent and curious, enjoys cozy spaces and naps.", imageName: "pawprint.circle"),
        PetItem(id: "3", name: "Hamster", species: "Cricetinae", description: "Small and active pet, often kept in cages with wheels.", imageName: "pawprint"),
        PetItem(id: "4", name: "Rabbit", species: "Oryctolagus cuniculus", description: "Gentle and social, loves vegetables and hopping around.", imageName: "hare.fill"),
        PetItem(id: "5", name: "Turtle", species: "Testudines", description: "Calm and long-lived, recognized for their hard shells.", imageName: "tortoise.fill"),
        PetItem(id: "6", name: "Parrot", species: "Psittaciformes", description: "Colorful and intelligent, some can mimic human speech.", imageName: "bird.fill")
    ]
}
