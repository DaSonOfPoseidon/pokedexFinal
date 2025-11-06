//
//  PokemonData.swift
//  pokedexFinal
//
//  Created by Jackson Keithley on 4/21/24.
//

import Foundation
import SwiftUI

// MARK: - Error Handling

enum DataError: Error {
    case fileNotFound(String)
    case decodingFailed(Error)

    var localizedDescription: String {
        switch self {
        case .fileNotFound(let filename):
            return "Failed to load \(filename).json from bundle."
        case .decodingFailed(let error):
            return "Failed to decode data: \(error.localizedDescription)"
        }
    }
}

// MARK: - Data Loading

func decodePokemon(from filename: String) -> Result<[Pokemon], DataError> {
    guard let url = Bundle.main.url(forResource: filename, withExtension: "json"),
          let data = try? Data(contentsOf: url) else {
        return .failure(.fileNotFound(filename))
    }

    let decoder = JSONDecoder()
    do {
        let pokemonData = try decoder.decode([Pokemon].self, from: data)
        return .success(pokemonData)
    } catch {
        return .failure(.decodingFailed(error))
    }
}

// MARK: - Type Colors

struct TypeColor {
    let type: String

    var swiftUIColor: Color {
        Color(hex: hexValue)
    }

    var hexValue: String {
        switch type {
        case "Normal":
            return "A8A77A"
        case "Fire":
            return "EE8130"
        case "Water":
            return "6390F0"
        case "Electric":
            return "F7D02C"
        case "Grass":
            return "7AC74C"
        case "Ice":
            return "96D9D6"
        case "Fighting":
            return "C22E28"
        case "Poison":
            return "A33EA1"
        case "Ground":
            return "E2BF65"
        case "Flying":
            return "A98FF3"
        case "Psychic":
            return "F95587"
        case "Bug":
            return "A6B91A"
        case "Rock":
            return "B6A136"
        case "Ghost":
            return "735797"
        case "Dragon":
            return "6F35FC"
        case "Dark":
            return "705746"
        case "Steel":
            return "B7B7CE"
        case "Fairy":
            return "D685AD"
        default:
            return "D3D3D3"
        }
    }
}

// MARK: - Deprecated Functions (kept for backwards compatibility)

@available(*, deprecated, message: "Use TypeColor struct instead")
func typeColor(type: String) -> String {
    TypeColor(type: type).hexValue
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0) // Default color is black if format is wrong
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
