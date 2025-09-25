//
//  PetItemModel.swift
//  PetCare
//
//  Created by Harris Adnan on 9/25/25.
//


import Foundation

struct PetItem: Identifiable, Codable, Hashable {
    var id: String
    var name: String
    var species: String
    var description: String
    var imageName: String
    var isFavorite: Bool = false
}
