//
//  AboutView.swift
//  PetCare
//
//  Created by Harris Adnan on 9/25/25.
//

// AboutView.swift
// PetCare

import SwiftUI

struct AboutView: View {
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "pawprint.circle.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 100)
                .foregroundStyle(.green)

            Text("About PetCare")
                .font(.largeTitle.weight(.bold))

            Text("PetCare helps you explore different pets, view their details, and mark your favorites. Built with SwiftUI using grids, navigation, persistence, and tab views.")
                .font(.body)
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)

            Text("Made for Exam.")
                .font(.caption)
                .foregroundStyle(.tertiary)
        }
        .padding()
    }
}
