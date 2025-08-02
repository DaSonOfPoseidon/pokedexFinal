//
//  TypeBubbleView.swift
//  pokedexFinal
//
//  Created by Jackson Keithley on 5/4/24.
//

import SwiftUI

struct TypeBubbleView: View {
    var type: String
    var body: some View {
        Text(type)
            .font(.headline)
            .frame(width: 85, height: 35)
            .background(Color(hex: (typeColor(type: type))))
            .cornerRadius(45)
        
            
    }
}

#Preview {
    VStack{
        TypeBubbleView(type: "Normal")
        TypeBubbleView(type: "Fire")
        TypeBubbleView(type: "Water")
        TypeBubbleView(type: "Electric")
        TypeBubbleView(type: "Grass")
        TypeBubbleView(type: "Ice")
        TypeBubbleView(type: "Fighting")
        TypeBubbleView(type: "Poison")
        TypeBubbleView(type: "Ground")
        TypeBubbleView(type: "Flying")
        TypeBubbleView(type: "Psychic")
        TypeBubbleView(type: "Bug")
        TypeBubbleView(type: "Rock")
        TypeBubbleView(type: "Ghost")
        TypeBubbleView(type: "Dragon")
        TypeBubbleView(type: "Dark")
        TypeBubbleView(type: "Steel")
        TypeBubbleView(type: "Fairy")
    }

}
