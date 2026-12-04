//
//  AboutDetailView.swift
//  TurismoTotal
//
//  Created by Usuario invitado on 04/12/2026.
//

import SwiftUI

struct AboutDetailView: View {
    
    var body: some View {
        VStack(spacing: 20) {
            
            // Logotipo de la aplicación
            Image(systemName: "map.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 100, height: 100)
                .foregroundColor(.blue)
            
            // Nombre de la aplicación
            Text("TurismoTotal")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            Text("Descubre los monumentos y lugares más emblemáticos de España.")
                .font(.body)
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
                .padding(.horizontal)
            
            Divider()
                .padding(.vertical)
            
            // Información del proyecto
            VStack(spacing: 12) {
                Text("Acerca del proyecto")
                    .font(.title2)
                    .fontWeight(.semibold)
                
                Text("""
                Esta aplicación permite consultar diferentes
                puntos de interés turístico, conocer sus
                características, puntuaciones y ubicaciones.
                """)
                .multilineTextAlignment(.center)
                
                Text("Desarrollado por:")
                    .fontWeight(.semibold)
                    .padding(.top)
                
                Text("Jorge Jimenez")
                    .font(.headline)
                    .foregroundColor(.blue)
                
                Text("Asignatura: Desarrollo de aplicaciones móviles")
                    .font(.footnote)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            Text("Versión Alfa")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
        .navigationTitle("Acerca de")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        AboutDetailView()
    }
}
