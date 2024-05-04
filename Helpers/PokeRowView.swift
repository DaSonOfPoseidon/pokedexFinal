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
                .font(.subheadline)
        }
    }
}
