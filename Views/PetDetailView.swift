//
//  PetDetailView.swift
//  PetCare
//
//  Created by Harris Adnan on 9/25/25.
//


import SwiftUI

struct PetDetailView: View {
    @EnvironmentObject var petData: PetData
    let item: PetItem

    private var currentItem: PetItem? {
        petData.items.first { $0.id == item.id }
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                Image(systemName: item.imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 200)
                    .clipShape(RoundedRectangle(cornerRadius: 12))

                VStack(alignment: .leading, spacing: 8) {
                    Text(item.name)
                        .font(.largeTitle.weight(.bold))
                    Text(item.species)
                        .font(.title3)
                        .foregroundStyle(.secondary)
                    Divider()
                    Text(item.description)
                        .font(.body)
                }

                Button {
                    petData.toggleFavorite(for: item)
                } label: {
                    Label(
                        currentItem?.isFavorite == true ? "Remove from Favorites" : "Add to Favorites",
                        systemImage: currentItem?.isFavorite == true ? "heart.slash.fill" : "heart.fill"
                    )
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                }
                .tint(currentItem?.isFavorite == true ? .red : .blue)
                .buttonStyle(.borderedProminent)
                .padding(.top)

                Spacer()
            }
            .padding()
        }
        .navigationTitle(item.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

