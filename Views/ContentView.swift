//
//  ContentView.swift
//  PetCare
//
//  Created by Harris Adnan on 9/25/25.
//



import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            PetGridView()
                .tabItem {
                    Label("Catalog", systemImage: "pawprint")
                }

            FavoritesView()
                .tabItem {
                    Label("Favorites", systemImage: "heart.fill")
                }

            AboutView()
                .tabItem {
                    Label("About", systemImage: "info.circle")
                }
        }
    }
}
