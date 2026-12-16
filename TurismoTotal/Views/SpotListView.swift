//
//  SpotListView.swift
//  TurismoTotal
//
//  Created by Usuario invitado on 25/11/2026.
//
import SwiftUI

struct SpotListView: View {

    @Bindable var viewModel: SpotListViewModel

    var body: some View {
        NavigationSplitView {
            VStack(spacing: 0) {
                CategoryFilterBar(viewModel: viewModel)

                if viewModel.filteredSpots.isEmpty {
                    ContentUnavailableView {
                        Label("Sin resultados", systemImage: "magnifyingglass")
                    } description: {
                        Text("No hay lugares turísticos que coincidan con tu búsqueda.")
                    } actions: {
                        Button("Limpiar filtros") {
                            viewModel.resetFilters()
                        }
                        .buttonStyle(.borderedProminent)
                    }
                } else {
                    List(viewModel.filteredSpots, selection: $viewModel.selectedSpotID) { spot in
                        NavigationLink(value: spot.id) {
                            SpotRowView(spot: spot)
                        }
                    }
                    .listStyle(.insetGrouped)
                }
            }
            .navigationTitle("Turismo España")
            .searchable(
                text: $viewModel.searchText,
                placement: .navigationBarDrawer(displayMode: .always),
                prompt: "Buscar monumento, ciudad o etiqueta..."
            )
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    NavigationLink {
                        AboutDetailView()
                    } label: {
                        Image(systemName: "info.circle")
                    }
                }

                ToolbarItem(placement: .topBarTrailing) {
                    Text(viewModel.spotsCountText)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
        } detail: {
            if let spotID = viewModel.selectedSpotID {
                SpotDetailView(spotID: spotID, viewModel: viewModel)
            } else {
                ContentUnavailableView(
                    "Selecciona un lugar",
                    systemImage: "mappin.and.ellipse",
                    description: Text("Elige un punto de interés de la lista para ver toda su información.")
                )
            }
        }
    }
}

struct CategoryFilterBar: View {

    @Bindable var viewModel: SpotListViewModel

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(viewModel.availableCategories, id: \.self) { category in
                    Button {
                        viewModel.selectedCategory = category
                    } label: {
                        Text(category)
                            .font(.subheadline)
                            .fontWeight(viewModel.selectedCategory == category ? .semibold : .regular)
                            .padding(.horizontal, 14)
                            .padding(.vertical, 6)
                            .background(
                                viewModel.selectedCategory == category
                                ? Color.blue
                                : Color(.secondarySystemBackground)
                            )
                            .foregroundColor(
                                viewModel.selectedCategory == category
                                ? .white
                                : .primary
                            )
                            .clipShape(Capsule())
                    }
                }
            }
            .padding(.horizontal)
            .padding(.vertical, 8)
        }
    }
}


