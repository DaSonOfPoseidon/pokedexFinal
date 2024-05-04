//
//  PokemonData.swift
//  pokedexFinal
//
//  Created by Jackson Keithley on 4/21/24.
//

import Foundation
import SwiftUI

func decodePokemon(from filename: String) -> [Pokemon] {
    guard let url = Bundle.main.url(forResource: filename, withExtension: "json"),
          let data = try? Data(contentsOf: url) else {
        fatalError("Failed to load \(filename).json from bundle.")
    }
    
    let decoder = JSONDecoder()
    do {
        let pokemonData = try decoder.decode([Pokemon].self, from: data)
        return pokemonData
    } catch {
        fatalError("Failed to decode data: \(error)")
    }
}

func isEven(_ num: Int) -> Bool { return num % 2 == 0 }

func typeColors(_ typeString: String) -> Color {
    switch typeString {
    case "Bug": return Color.green
    case "Dark": return Color.black
    case "Dragon": return Color.purple
    case "Electric": return Color.yellow
    case "Fairy": return Color.pink
    case "Fighting": return Color.red
    case "Fire": return Color.orange
    case "Flying": return Color.blue.opacity(0.4)
    case "Ghost": return Color.purple.opacity(0.6)
    case "Grass": return Color.green.opacity(0.8)
    case "Ground": return Color.brown.opacity(0.8)
    case "Ice": return Color.cyan
    case "Normal": return Color.gray
    case "Poison": return Color.purple.opacity(0.7)
    case "Psychic": return Color.pink.opacity(0.7)
    case "Rock": return Color.brown
    case "Steel": return Color.gray.opacity(0.5)
    case "Water": return Color.blue
    default: return Color.gray.opacity(0.2)
    }
}
