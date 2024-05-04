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
    var pokedex: [Pokemon] = decodePokemon(from: "pokedex")
    var body: some View {
                NavigationSplitView{
                    ScrollView {
                        HStack(alignment: .top) {
                            VStack {
                                ForEach(pokedex) { pokemon in //odds
                                    if (!isEven(pokemon.id)) {
                                        NavigationLink {
                                            PokeDetailView(pokemon: pokemon)
                                        } label: {
                                            PokeRowView(pokemon: pokemon)
                                        }
                                    }
                                }
                            }
                            VStack {
                                ForEach(pokedex) { pokemon in //evens
                                    if (isEven(pokemon.id)) { //
                                        NavigationLink {
                                            PokeDetailView(pokemon: pokemon)
                                        } label: {
                                            PokeRowView(pokemon: pokemon) //Update to the name underneath
                                        }
                                    }
                                }
                            }
                            
                        }
                    }
                } detail: {
                    Text("Select a Pokemon")
                }
            }
        }
    


#Preview {
    
    ContentView()
}
