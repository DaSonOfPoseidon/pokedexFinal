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
            .offset(y: -10)
            .frame(width: 150, height: 150)
            .shadow(radius: 7)
            .padding(20)
            .background(Color.gray)
            .cornerRadius(20)


    }
}

#Preview {
    PokeImageView(imgStr: "9")
}
