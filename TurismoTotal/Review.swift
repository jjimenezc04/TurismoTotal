//
//  Review.swift
//  TurismoTotal
//
//  Created by Usuario invitado on 25/11/2026.
//
import Foundation

struct Review: Codable, Identifiable {
    let id: UUID
    let spotID: UUID
    let username: String
    let comment: String
    let rating: Double
    let createdAt: Date
}
