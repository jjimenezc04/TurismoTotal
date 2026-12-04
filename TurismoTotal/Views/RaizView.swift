//
//  RaizView.swift
//  TurismoTotal
//
//  Created by Usuario invitado on 04/12/2026.
//
import SwiftUI

enum Pestana: Hashable {
    case explorar
    case mapa
    case favoritos
    case ajustes
}

struct RaizView: View {
    
    @State private var viewModel = SpotListViewModel()
    @State private var pestanaSeleccionada: Pestana = .explorar
    
    var body: some View {
        TabView(selection: $pestanaSeleccionada) {
            
            // 1. Explorar (NavigationSplitView)
            Tab("Explorar", systemImage: "safari", value: .explorar) {
                SpotListView(viewModel: viewModel)
            }
            
            // 2. Mapa (Provisional)
            Tab("Mapa", systemImage: "map", value: .mapa) {
                MapaProvisionalView(viewModel: viewModel)
            }
            
            // 3. Favoritos (NavigationStack + navigationDestination)
            Tab("Favoritos", systemImage: "heart.fill", value: .favoritos) {
                FavoritosView(viewModel: viewModel)
            }
            .badge(viewModel.favoritesCount)
            
            // 4. Ajustes (Provisional para Entregable 3)
            Tab("Ajustes", systemImage: "gearshape", value: .ajustes) {
                AjustesProvisionalView()
            }
        }
    }
}

// MARK: - Vistas provisionales para Mapa y Ajustes

struct MapaProvisionalView: View {
    let viewModel: SpotListViewModel
    
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "Mapa en desarrollo",
                systemImage: "map.fill",
                description: Text("Aquí se mostrarán los \(viewModel.spots.count) puntos turísticos en el mapa.")
            )
            .navigationTitle("Mapa")
        }
    }
}

struct AjustesProvisionalView: View {
    var body: some View {
        NavigationStack {
            List {
                Section("Aplicación") {
                    NavigationLink("Acerca de TurismoTotal") {
                        AboutDetailView()
                    }
                }
                Section {
                    Text("Opciones de configuración disponibles en el Entregable 3.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Ajustes")
        }
    }
}

#Preview {
    RaizView()
}
