//
//  Spot.swift
//  TurismoTotal
//
//  Created by Usuario invitado on 25/11/2026.
//
//
//  Spot.swift
//  TurismoTotal
//
import Foundation
import MapKit
import SwiftUI

struct Spot: Codable, Identifiable, Hashable {
    let id: UUID
    let title: String
    let description: String
    let category: String
    let rating: Double
    let visitCount: Int
    var isFavorite: Bool
    let createdAt: Date
    let tags: [String]
    let imageURL: URL
    let webURL: URL?
    let latitude: Double
    let longitude: Double
    
    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
    
    var mapCameraPosition: MapCameraPosition {
        .region(
            MKCoordinateRegion(
                center: coordinate,
                latitudinalMeters: 800,
                longitudinalMeters: 800
            )
        )
    }
}
