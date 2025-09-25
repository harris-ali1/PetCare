//
//  PetCareApp.swift
//  PetCare
//
//  Created by Harris Adnan on 9/25/25.
//


import SwiftUI

@main
struct PetCareApp: App {
    @StateObject private var petData = PetData()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(petData)
        }
    }
}
