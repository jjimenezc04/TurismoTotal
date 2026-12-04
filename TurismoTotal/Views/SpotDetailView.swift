//
//  SpotDetailView.swift
//  TurismoTotal
//
//  Created by Usuario invitado on 25/11/2026.
//
import SwiftUI
import Kingfisher
import MapKit

struct SpotDetailView: View {

    let spotID: UUID
    @Bindable var viewModel: SpotListViewModel

    private var spot: Spot? {
        viewModel.spot(withID: spotID)
    }

    var body: some View {
        Group {
            if let spot {
                ScrollView {
                    VStack(alignment: .leading, spacing: 18) {
                        
                        // 1. Imagen principal con Kingfisher (Bloque C)
                        KFImage(spot.imageURL)
                            .placeholder {
                                ZStack {
                                    RoundedRectangle(cornerRadius: 16)
                                        .fill(Color(.secondarySystemBackground))
                                    VStack(spacing: 8) {
                                        ProgressView()
                                        Text("Cargando imagen...")
                                            .font(.caption)
                                            .foregroundStyle(.secondary)
                                    }
                                }
                                .frame(height: 220)
                            }
                            .setProcessor(DownsamplingImageProcessor(size: CGSize(width: 900, height: 660)))
                            .cacheOriginalImage()
                            .fade(duration: 0.3)
                            .resizable()
                            .scaledToFill()
                            .frame(height: 220)
                            .frame(maxWidth: .infinity)
                            .clipped()
                            .clipShape(RoundedRectangle(cornerRadius: 16))

                        // 2. Título, categoría y valoración
                        HStack(alignment: .top) {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(spot.title)
                                    .font(.title2)
                                    .fontWeight(.bold)
                                
                                Text(spot.category)
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }
                            
                            Spacer()
                            
                            Label(String(format: "%.1f", spot.rating), systemImage: "star.fill")
                                .font(.headline)
                                .foregroundStyle(.orange)
                        }

                        // 3. Descripción
                        Text(spot.description)
                            .font(.body)

                        // 4. Etiquetas
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack {
                                ForEach(spot.tags, id: \.self) { tag in
                                    Text("#\(tag)")
                                        .font(.caption)
                                        .padding(.horizontal, 10)
                                        .padding(.vertical, 5)
                                        .background(Color.blue.opacity(0.1))
                                        .foregroundStyle(.blue)
                                        .clipShape(Capsule())
                                }
                            }
                        }

                        Divider()

                        // 5. Mapa interactivo (Bloque D - MapKit)
                        VStack(alignment: .leading, spacing: 8) {
                            Label("Ubicación", systemImage: "map.fill")
                                .font(.headline)

                            Map(initialPosition: spot.mapCameraPosition) {
                                Annotation(spot.title, coordinate: spot.coordinate, anchor: .bottom) {
                                    SpotMapPinView(title: spot.title, category: spot.category)
                                }
                                .annotationTitles(.hidden)
                            }
                            .mapStyle(.standard(elevation: .realistic))
                            .mapControls {
                                MapCompass()
                                MapScaleView()
                            }
                            .frame(height: 240)
                            .clipShape(RoundedRectangle(cornerRadius: 16))
                            .overlay(
                                RoundedRectangle(cornerRadius: 16)
                                    .stroke(Color.secondary.opacity(0.2), lineWidth: 1)
                            )
                        }

                        // 6. Apertura segura del enlace web oficial en Safari (Bloque E)
                        if let webURL = spot.webURL {
                            Link(destination: webURL) {
                                HStack {
                                    Label("Visitar web oficial", systemImage: "safari")
                                    Spacer()
                                    Image(systemName: "arrow.up.right")
                                        .font(.footnote)
                                }
                                .frame(maxWidth: .infinity)
                            }
                            .buttonStyle(.borderedProminent)
                            .padding(.top, 4)
                        }
                    }
                    .padding()
                }
                .navigationTitle(spot.title)
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button {
                            viewModel.toggleFavorite(for: spot.id)
                        } label: {
                            Image(systemName: spot.isFavorite ? "heart.fill" : "heart")
                                .foregroundStyle(spot.isFavorite ? .red : .primary)
                        }
                    }
                }
            } else {
                ContentUnavailableView("Lugar no encontrado", systemImage: "exclamationmark.triangle")
            }
        }
    }
}

// MARK: - Vista de la anotación personalizada en el mapa
struct SpotMapPinView: View {
    let title: String
    let category: String

    var body: some View {
        VStack(spacing: 2) {
            HStack(spacing: 6) {
                Image(systemName: "mappin.circle.fill")
                    .font(.title3)
                    .foregroundStyle(.red)
                
                VStack(alignment: .leading, spacing: 1) {
                    Text(title)
                        .font(.caption)
                        .fontWeight(.bold)
                        .foregroundStyle(.primary)
                        .lineLimit(1)
                    
                    Text(category)
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(.ultraThinMaterial)
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .shadow(color: .black.opacity(0.15), radius: 4, y: 2)

            Image(systemName: "triangle.fill")
                .font(.system(size: 8))
                .rotationEffect(.degrees(180))
                .foregroundStyle(.red)
                .offset(y: -2)
        }
    }
}
