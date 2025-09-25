//
//  FavoritesView.swift
//  PetCare
//
//  Created by Harris Adnan on 9/25/25.
//


import SwiftUI

struct FavoritesView: View {
    @EnvironmentObject var petData: PetData

    var body: some View {
        NavigationStack {
            Group {
                if petData.favorites.isEmpty {
                    EmptyStateView(
                        icon: "heart.slash",
                        title: "No Favorites Yet",
                        description: "Your favorite pets will appear here."
                    )
                } else {
                    List(petData.favorites) { item in
                        NavigationLink(value: item) {
                            HStack {
                                Image(systemName: item.imageName)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 40, height: 40)
                                    .padding(6)

                                VStack(alignment: .leading) {
                                    Text(item.name).font(.headline)
                                    Text(item.species).font(.subheadline).foregroundColor(.secondary)
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("Favorites")
            .navigationDestination(for: PetItem.self) { item in
                PetDetailView(item: item)
            }
        }
    }
}
