//
//  SpotListViewModel.swift
//  TurismoTotal
//
//  Created by Usuario invitado on 04/12/2026.
//
import Foundation
import Observation

@Observable
@MainActor
final class SpotListViewModel {
    
    // MARK: - Estado almacenado
    private(set) var spots: [Spot] = []
    var searchText: String = ""
    var selectedCategory: String = "Todas"
    
    /// Selección activa para NavigationSplitView en Explorar
    var selectedSpotID: UUID?
    
    // MARK: - Propiedades computadas
    
    var availableCategories: [String] {
        let uniqueCategories = Set(spots.map { $0.category })
        return ["Todas"] + uniqueCategories.sorted()
    }
    
    var filteredSpots: [Spot] {
        spots.filter { spot in
            let matchesCategory = selectedCategory == "Todas" || spot.category == selectedCategory
            
            let matchesSearch: Bool
            if searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                matchesSearch = true
            } else {
                let query = searchText.lowercased()
                matchesSearch = spot.title.lowercased().contains(query) ||
                                spot.description.lowercased().contains(query) ||
                                spot.tags.contains { $0.lowercased().contains(query) }
            }
            
            return matchesCategory && matchesSearch
        }
    }
    
    /// Lugares marcados como favoritos (para la pestaña Favoritos)
    var favoriteSpots: [Spot] {
        spots.filter { $0.isFavorite }
    }
    
    /// Número total de favoritos para el .badge del TabView
    var favoritesCount: Int {
        favoriteSpots.count
    }
    
    /// Spot actualmente seleccionado en NavigationSplitView
    var selectedSpot: Spot? {
        guard let selectedSpotID else { return nil }
        return spots.first { $0.id == selectedSpotID }
    }
    
    var spotsCountText: String {
        let count = filteredSpots.count
        return count == 1 ? "1 lugar" : "\(count) lugares"
    }
    
    // MARK: - Inicialización
    init() {
        loadSpots()
    }
    
    // MARK: - Acciones
    func loadSpots() {
        if let loadedSpots = JSONLoader.loadSpots() {
            self.spots = loadedSpots
        }
    }
    
    func spot(withID id: UUID) -> Spot? {
        spots.first { $0.id == id }
    }
    
    func toggleFavorite(for spotID: UUID) {
        guard let index = spots.firstIndex(where: { $0.id == spotID }) else { return }
        spots[index].isFavorite.toggle()
    }
    
    func resetFilters() {
        searchText = ""
        selectedCategory = "Todas"
    }
}
