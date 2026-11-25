//
//  JSONLoader.swift
//  TurismoTotal
//
//  Created by Usuario invitado on 25/11/2026.
//
import Foundation

struct JSONLoader {

    static func loadSpots() -> [Spot]? {

        // Buscar el archivo JSON dentro del Bundle
        guard let url = Bundle.main.url(
            forResource: "spots",
            withExtension: "json"
        ) else {
            print("❌ Error: No se encuentra puntos_interes_espana.json en Bundle.main")
            return nil
        }

        do {
            // Leer los datos del archivo
            let data = try Data(contentsOf: url)

            // Configurar el decodificador
            let decoder = JSONDecoder()
            decoder.dateDecodingStrategy = .iso8601

            // Decodificar el JSON en un array de Spot
            let spots = try decoder.decode([Spot].self, from: data)

            print("✅ JSON cargado correctamente.")
            print("📍 Número de puntos turísticos: \(spots.count)")

            return spots

        } catch DecodingError.keyNotFound(let key, let context) {

            print("""
            ❌ Error: Falta una clave obligatoria en el JSON.
            Clave: \(key.stringValue)
            Ruta: \(context.codingPath)
            Descripción: \(context.debugDescription)
            """)

        } catch DecodingError.typeMismatch(let type, let context) {

            print("""
            ❌ Error: Tipo de dato incorrecto.
            Tipo esperado: \(type)
            Ruta: \(context.codingPath)
            Descripción: \(context.debugDescription)
            """)

        } catch DecodingError.valueNotFound(let type, let context) {

            print("""
            ❌ Error: Se ha encontrado un valor nulo inesperado.
            Tipo esperado: \(type)
            Ruta: \(context.codingPath)
            Descripción: \(context.debugDescription)
            """)

        } catch DecodingError.dataCorrupted(let context) {

            print("""
            ❌ Error: El contenido JSON está corrupto o tiene un formato inválido.
            Ruta: \(context.codingPath)
            Descripción: \(context.debugDescription)
            """)

        } catch {

            print("❌ Error al cargar el archivo JSON: \(error.localizedDescription)")
        }

        return nil
    }
}

