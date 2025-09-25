//
//  EmptyStateView.swift
//  PetCare
//
//  Created by Harris Adnan on 9/25/25.
//



import SwiftUI

struct EmptyStateView: View {
    var icon: String
    var title: String
    var description: String

    var body: some View {
        ContentUnavailableView {
            Image(systemName: icon)
                .font(.system(size: 60))
            Text(title)
                .font(.title.bold())
        } description: {
            Text(description)
        }
        .foregroundStyle(.secondary)
        .padding()
    }
}
