//
//  PokeDetailView.swift
//  pokedexFinal
//
//  Created by Jackson Keithley on 4/21/24.
//

import SwiftUI

struct PokeDetailView: View {
    var pokemon: Pokemon
    let columns: [GridItem] = Array(repeating: GridItem(.flexible()), count: 3)
        
    var body: some View {
        ScrollView {
            VStack(alignment: .center) {
                Image("\(pokemon.id)")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 200, height: 200)
                    .padding(.horizontal, 95)
                    .padding(.top, 100)
                    .padding(.bottom, 30)
                    .background(Color.gray.opacity(0.4))
                    .cornerRadius(50)
                    .offset(y: -100)
                    .padding(.bottom, -85)
                
                Text(pokemon.name)
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .shadow(radius: 2)
                
                HStack(spacing: 15) { // Poke Type Balloons
                    ForEach(pokemon.type, id: \.self) { type in
                        TypeBubbleView(type: type.rawValue)
                    }
                    
                }//HStack
            }//Vstack
            
            Spacer()
                .frame(height: 20)
            HStack(alignment: .center) {
                VStack {
                    Text(pokemon.height)
                        .font(.title2)
                        .bold()
                    
                    Text("Height")
                        .font(.caption2)
                }
                .padding(.horizontal, 18)

                VStack {
                    Text(pokemon.weight)
                        .font(.title2)
                        .bold()
                    Text("Weight")
                        .font(.caption2)
                }
            }
            Spacer()
                .frame(height: 40)
            
            VStack {
                StatsView(stats: pokemon.base)
            }//Vstack
            Spacer()
                .frame(height: 50)
            VStack {
                Text("Weaknesses")
                    .font(.title3)
                    .bold()
                
                

                    LazyVGrid(columns: columns, alignment: .center, spacing: 10) {
                        ForEach(pokemon.weaknesses, id: \.self) { type in
                            TypeBubbleView(type: type.rawValue)
                        }
                    }
                    .padding(.horizontal, 50)
            }
        }//ScrollView
    }//View
}//Struct
    



struct PokeDetailView_Previews: PreviewProvider {
    static var previews: some View {
        if case .success(let pokedex) = decodePokemon(from: "pokedex") {
            PokeDetailView(pokemon: pokedex[4])
        } else {
            Text("Failed to load Pokemon data")
        }
    }
}
