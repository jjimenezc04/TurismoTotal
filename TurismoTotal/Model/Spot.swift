//
//  Spot.swift
//  TurismoTotal
//
//  Created by Usuario invitado on 25/11/2026.
//
import Foundation

struct Spot: Codable, Identifiable {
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
    let webURL: URL
    let latitude: Double
    let longitude: Double
}

