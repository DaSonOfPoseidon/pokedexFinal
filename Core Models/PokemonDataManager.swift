//
//  PokemonDataManager.swift
//  pokedexFinal
//
//  Created for dynamic Pokemon data loading
//

import Foundation
import Combine

class PokemonDataManager: ObservableObject {
    @Published var allPokemon: [Pokemon] = []
    @Published var isLoading = false
    @Published var error: DataError?

    // Support multiple data sources for future extensibility
    enum DataSource {
        case bundle(String)           // Local JSON files
        case remote(URL)              // Future: PokeAPI or custom backend
        case cache                    // Future: Local persistence
    }

    // Load Pokemon from specified data sources
    func loadPokemon(from sources: [DataSource]) {
        isLoading = true
        error = nil
        var loadedPokemon: [Pokemon] = []

        for source in sources {
            switch source {
            case .bundle(let filename):
                let result = decodePokemon(from: filename)
                switch result {
                case .success(let pokemon):
                    loadedPokemon.append(contentsOf: pokemon)
                case .failure(let dataError):
                    error = dataError
                    isLoading = false
                    return
                }
            case .remote:
                // Future implementation for dynamic updates from remote API
                break
            case .cache:
                // Future implementation for offline support and caching
                break
            }
        }

        // Sort by ID to ensure consistent ordering
        allPokemon = loadedPokemon.sorted { $0.id < $1.id }
        isLoading = false
    }

    // Future: Download new generation data from remote source
    func updateFromRemote() async {
        // This allows adding new generations without app updates
        // Implementation placeholder for future enhancement
    }

    // Helper to reload data (useful for pull-to-refresh)
    func reload(from sources: [DataSource]) {
        loadPokemon(from: sources)
    }
}
