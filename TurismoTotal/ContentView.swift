//
//  ContentView.swift
//  TurismoTotal
//
//  Created by Usuario invitado on 25/11/2026.
//

import SwiftUI

struct ContentView: View {
    @State private var spots: [Spot] = []

        var body: some View {
            NavigationStack {
                List(spots) { spot in
                    VStack(alignment: .leading, spacing: 5) {

                        Text(spot.title)
                            .font(.headline)

                        Text(spot.category)
                            .font(.subheadline)

                        Text("⭐ \(spot.rating, specifier: "%.1f")")
                    }
                }
                .navigationTitle("Turismo España")
                .onAppear {
                    if let loadedSpots = JSONLoader.loadSpots() {
                        spots = loadedSpots
                    }
                }
            }
        }
}

#Preview {
    SpotListView()
}
