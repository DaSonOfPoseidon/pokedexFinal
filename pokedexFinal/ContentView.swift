//
//  ContentView.swift
//  pokedexFinal
//
//  Created by Jackson Keithley on 4/20/24.
//
/// Resources:
///
///

import SwiftUI

struct ContentView: View {
    @StateObject private var dataManager = PokemonDataManager()
    @State private var searchText = ""

    // Filter Pokemon based on search text
    var filteredPokemon: [Pokemon] {
        if searchText.isEmpty {
            return dataManager.allPokemon
        }
        return dataManager.allPokemon.filter {
            $0.name.localizedCaseInsensitiveContains(searchText) ||
            String($0.id).contains(searchText)
        }
    }

    // Two-column grid layout for better performance
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {
        NavigationSplitView {
            VStack(spacing: 0) {
                // Header
                VStack {
                    Text("Jackson's Pokedex")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .padding(.top, 20)
                        .padding(.bottom, 10)
                        .shadow(radius: 10)
                        .frame(width: 400)

                    // Pokemon count badge
                    if !dataManager.allPokemon.isEmpty {
                        Text("\(dataManager.allPokemon.count) Pokemon")
                            .font(.caption)
                            .foregroundColor(.white.opacity(0.8))
                            .padding(.bottom, 10)
                    }
                }
                .background(Color(hex: "#C0392B"))

                // Search bar
                if !dataManager.allPokemon.isEmpty {
                    HStack {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.gray)
                        TextField("Search Pokemon", text: $searchText)
                            .textFieldStyle(.plain)
                    }
                    .padding(8)
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(10)
                    .padding(.horizontal)
                    .padding(.vertical, 8)
                }

                // Content area
                if dataManager.isLoading {
                    Spacer()
                    ProgressView("Loading Pokemon...")
                        .padding()
                    Spacer()
                } else if let error = dataManager.error {
                    Spacer()
                    ErrorView(error: error) {
                        dataManager.loadPokemon(from: [.bundle("pokedex")])
                    }
                    Spacer()
                } else {
                    ScrollView {
                        LazyVGrid(columns: columns, spacing: 10) {
                            ForEach(filteredPokemon) { pokemon in
                                NavigationLink {
                                    PokeDetailView(pokemon: pokemon)
                                } label: {
                                    PokeRowView(pokemon: pokemon)
                                }
                                .buttonStyle(PlainButtonStyle())
                            }
                        }
                        .padding(.horizontal, 8)
                    }
                }
            }
        } detail: {
            Text("Select a Pokemon")
        }
        .onAppear {
            // Load Pokemon data when view appears
            if dataManager.allPokemon.isEmpty {
                dataManager.loadPokemon(from: [.bundle("pokedex")])
            }
        }
    }
}
    


#Preview {
    
    ContentView()
}
