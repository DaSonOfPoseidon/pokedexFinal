//
//  PokeRowView.swift
//  pokedexFinal
//
//  Created by Jackson Keithley on 4/24/24.
//

import SwiftUI

struct PokeRowView: View {
    var pokemon: Pokemon
    var body: some View {
        VStack {
            PokeImageView(imgStr: String(pokemon.id))
            Text(pokemon.name)
                .font(.title3)
                .offset(y: -35)
                .shadow(radius: 5)
                .bold()

        }
        .padding(.bottom, -30)
    }
}
