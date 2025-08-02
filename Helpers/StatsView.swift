//
//  StatsView.swift
//  pokedexFinal
//
//  Created by Jackson Keithley on 5/4/24.
//

import SwiftUI

struct StatsView: View {
    var stats: Stats
    var sides: CGFloat = 20
    var body: some View {
        VStack {
            Text("Base Stats")
                .font(.title3)
                .bold()
            Spacer()
                .frame(height: 20)
            HStack{
                Text("HP")
                    .padding(.leading, sides)
                Spacer()
                    .frame(width: 26)
                StatBarView(value: stats.hp, color: Color(hex: "#C0392B"))
                    .padding(.trailing, sides)
            }
            HStack{
                Text("ATK")
                    .padding(.leading, sides) //300 is top range
                Spacer()
                    .frame(width: 20)
                StatBarView(value: stats.attack, color: Color(hex: "#D35400"))
                    .padding(.trailing, sides)
            }
            HStack{
                Text("DEF")
                    .padding(.leading, sides)
                Spacer()
                    .frame(width: 20)
                StatBarView(value: stats.defense, color: Color(hex: "#4A69BD"))
                    .padding(.trailing, sides)
            }
            HStack{
                Text("SPA")
                    .padding(.leading, sides)
                Spacer()
                    .frame(width: 20)
                StatBarView(value: stats.spAttack, color: Color(hex: "#8E44AD"))
                    .padding(.trailing, sides)
            }
            HStack{
                Text("SPD")
                    .padding(.leading, sides)
                Spacer()
                    .frame(width: 20)
                StatBarView(value: stats.spDefense, color: Color(hex: "#27AE60"))
                    .padding(.trailing, sides)
            }
            HStack{
                Text("SPE")
                    .padding(.leading, sides)
                Spacer()
                    .frame(width: 20)
                StatBarView(value: stats.speed, color: Color(hex: "#F1C40F"))
                    .padding(.trailing, sides)
            }
        }
    }
}


struct StatsView_Previews: PreviewProvider {
    static var previews: some View {
                let pokedex = decodePokemon(from: "pokedex")
        StatsView(stats: pokedex[63].base)
            }

}
