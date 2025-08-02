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
                    VStack {
                        Text("Jackson's Pokedex")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .padding(.top, 20)
                            .padding(.bottom, 10)
                            .shadow(radius: 10)
                            .frame(width: 400)
                    }
                    .background(Color(hex: "#C0392B"))
                    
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
                                        .buttonStyle(PlainButtonStyle())
                                    }
                                }
                            }
                            VStack {
                                ForEach(pokedex) { pokemon in //evens
                                    if (isEven(pokemon.id)) { //
                                        NavigationLink {
                                            PokeDetailView(pokemon: pokemon)
                                        } label: {
                                            PokeRowView(pokemon: pokemon)
                                        }
                                        .buttonStyle(PlainButtonStyle())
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
