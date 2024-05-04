//
//  PokeDetailView.swift
//  pokedexFinal
//
//  Created by Jackson Keithley on 4/21/24.
//

import SwiftUI

struct PokeDetailView: View {
    var pokemon: Pokemon
    
    var body: some View {
        ScrollView {
            VStack(alignment: .center) {
                Image("\(pokemon.id)")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 150, height: 150)
                    .background(Color.gray.opacity(0.4))
                    .cornerRadius(50)
                    .shadow(radius: 15)
                
                Text(pokemon.name)
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .shadow(radius: 3)
                
                HStack { // Poke Type Balloons
                    ForEach(pokemon.type, id: \.self) { type in
                        Text(type.rawValue)
                            .padding(8)
                            .padding(.horizontal, 10)
                            .background(Color(hex: (typeColor(type: type.rawValue))))
                            .cornerRadius(45)
                    }
                }
            }
        }
    }
}
    



struct PokeDetailView_Previews: PreviewProvider {
    static var previews: some View {
                let pokedex = decodePokemon(from: "pokedex")
                PokeDetailView(pokemon: pokedex[10])
            }

}
