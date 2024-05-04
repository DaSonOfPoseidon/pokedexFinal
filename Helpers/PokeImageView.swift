//
//  PokeImageView.swift
//  pokedexFinal
//
//  Created by Jackson Keithley on 4/23/24.
//

import SwiftUI

struct PokeImageView: View {
    var imgStr: String
    var body: some View {
        Image(imgStr)
            .resizable()
            .frame(width: 180, height: 180)
            .shadow(radius: 7)
            .background(Color.gray)
            .cornerRadius(50)

    }
}

#Preview {
    PokeImageView(imgStr: "164")
}
