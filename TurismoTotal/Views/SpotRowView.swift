//
//  SpotRowView.swift
//  TurismoTotal
//
//  Created by Usuario invitado on 25/11/2026.
//
import SwiftUI
import Kingfisher

struct SpotRowView: View {

    let spot: Spot

    var body: some View {
        HStack(spacing: 15) {

            // Miniatura remota con Kingfisher y downsampling
            KFImage(spot.imageURL)
                .placeholder {
                    ZStack {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color(.secondarySystemBackground))
                        ProgressView()
                    }
                }
                .setProcessor(DownsamplingImageProcessor(size: CGSize(width: 180, height: 180)))
                .cacheOriginalImage()
                .fade(duration: 0.25)
                .resizable()
                .scaledToFill()
                .frame(width: 60, height: 60)
                .clipShape(RoundedRectangle(cornerRadius: 12))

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
