//
//  FavoritosView.swift
//  TurismoTotal
//
//  Created by Usuario invitado on 04/12/2026.
//
import SwiftUI

struct FavoritosView: View {
    
    @Bindable var viewModel: SpotListViewModel
    
    var body: some View {
        NavigationStack {
            Group {
                if viewModel.favoriteSpots.isEmpty {
                    ContentUnavailableView(
                        "Sin favoritos todavía",
                        systemImage: "heart.slash",
                        description: Text("Marca los lugares que más te gusten con el icono del corazón para guardarlos aquí.")
                    )
                } else {
                    List(viewModel.favoriteSpots) { spot in
                        NavigationLink(value: spot) {
                            SpotRowView(spot: spot)
                        }
                    }
                    .listStyle(.insetGrouped)
                }
            }
            .navigationTitle("Favoritos")
            .navigationDestination(for: Spot.self) { spot in
                SpotDetailView(spotID: spot.id, viewModel: viewModel)
            }
        }
    }
}
