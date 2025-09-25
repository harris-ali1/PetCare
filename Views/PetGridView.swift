//
//  PetGridView.swift
//  PetCare
//
//  Created by Harris Adnan on 9/25/25.
//


import SwiftUI

struct PetGridView: View {
    @EnvironmentObject var petData: PetData

    // Defines an adaptive grid layout with a minimum column size.
    let columns = [GridItem(.adaptive(minimum: 150))]

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 20) {
                    ForEach(petData.items) { item in
                        NavigationLink(value: item) {
                            PetGridCell(item: item)
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("Pets")
            .navigationDestination(for: PetItem.self) { item in
                PetDetailView(item: item)
            }
        }
    }
}

