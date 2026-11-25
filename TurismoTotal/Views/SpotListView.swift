//
//  SpotListView.swift
//  TurismoTotal
//
//  Created by Usuario invitado on 25/11/2026.
//
import SwiftUI

struct SpotListView: View {

    @State private var spots: [Spot] = []

    var body: some View {

        NavigationStack {

            List(spots) { spot in

                NavigationLink {
                    // Pantalla de detalle pendiente
                    SpotDetailPlaceholder(spot: spot)
                } label: {
                    SpotRowView(spot: spot)
                }
            }
            .listStyle(.insetGrouped)
            .navigationTitle("Turismo España")
            .toolbar {
                //Numero de lugares
                ToolbarItem(placement: .topBarTrailing) {
                    Text("\(spots.count) lugares")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                //About Detail
                ToolbarItem(placement: .topBarLeading) {
                    NavigationLink {
                        AboutDetailView()
                    } label: {
                        Image(systemName: "info.circle")
                            .font(.title2)
                    }
                }
            }
            .onAppear {
                loadSpots()
            }
        }
    }

    // Cargar los puntos turísticos
    private func loadSpots() {
        if let loadedSpots = JSONLoader.loadSpots() {
            spots = loadedSpots
        }
    }
}

// Vista provisional para la navegación
struct SpotDetailPlaceholder: View {

    let spot: Spot

    var body: some View {
        VStack(spacing: 15) {
            Image(systemName: "mappin.and.ellipse")
                .font(.system(size: 50))
                .foregroundColor(.blue)

            Text(spot.title)
                .font(.largeTitle)
                .fontWeight(.bold)

            Text(spot.description)
                .multilineTextAlignment(.center)
                .padding()

            Text("⭐ \(spot.rating, specifier: "%.1f")")
                .font(.title2)
        }
        .padding()
        .navigationTitle("Detalles")
        .navigationBarTitleDisplayMode(.inline)
    }
}

