//
//  SpotRowView.swift
//  TurismoTotal
//
//  Created by Usuario invitado on 25/11/2026.
//
import SwiftUI

struct SpotRowView: View {

    let spot: Spot

    // Icono según la categoría
    private var categoryIcon: String {
        switch spot.category.lowercased() {
        case "monumento":
            return "building.columns.fill"
        case "museo":
            return "building.2.fill"
        case "parque":
            return "leaf.fill"
        case "naturaleza":
            return "mountain.2.fill"
        case "cultura":
            return "theatermasks.fill"
        case "lugar histórico":
            return "globe.europe.africa.fill"
        default:
            return "mappin.and.ellipse"
        }
    }

    var body: some View {

        HStack(spacing: 15) {

            // Icono de categoría
            Image(systemName: categoryIcon)
                .font(.system(size: 28))
                .foregroundColor(.white)
                .frame(width: 60, height: 60)
                .background(Color.blue.gradient)
                .cornerRadius(12)

            // Información del lugar
            VStack(alignment: .leading, spacing: 6) {

                HStack {
                    Text(spot.title)
                        .font(.headline)
                        .lineLimit(1)

                    Spacer()

                    if spot.isFavorite {
                        Image(systemName: "heart.fill")
                            .foregroundColor(.red)
                    }
                }

                Text(spot.category)
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                HStack(spacing: 4) {
                    Image(systemName: "star.fill")
                        .foregroundColor(.orange)

                    Text(String(format: "%.1f", spot.rating))
                        .font(.subheadline)
                        .fontWeight(.semibold)
                }

                // Etiquetas
                HStack(spacing: 5) {
                    ForEach(spot.tags.prefix(3), id: \.self) { tag in
                        Text(tag)
                            .font(.caption2)
                            .padding(.horizontal, 7)
                            .padding(.vertical, 4)
                            .background(Color.blue.opacity(0.1))
                            .foregroundColor(.blue)
                            .clipShape(Capsule())
                    }
                }
            }
        }
        .padding(.vertical, 8)
    }
}
