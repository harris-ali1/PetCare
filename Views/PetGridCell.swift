//
//  PetGridCell.swift
//  PetCare
//
//  Created by Harris Adnan on 9/25/25.
//



import SwiftUI
// A view for a single cell in the catalog grid.
struct PetGridCell: View {
    let item: PetItem

    var body: some View {
        VStack(alignment: .leading) {
            Image(systemName: item.imageName)
                .resizable()
                .scaledToFit()
                .frame(height: 120)
                .padding()
                .background(.thinMaterial)
                .clipShape(RoundedRectangle(cornerRadius: 12))

            Text(item.name)
                .font(.headline)
                .lineLimit(1)

            Text(item.species)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            Spacer()
        }
        .padding()
        .background(.regularMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .overlay(alignment: .topTrailing) {
            if item.isFavorite {
                Image(systemName: "heart.fill")
                    .foregroundColor(.pink)
                    .padding(8)
                    .font(.title3)
            }
        }
    }
}
