//
//  StatBarView.swift
//  pokedexFinal
//
//  Created by Jackson Keithley on 5/4/24.
//

import SwiftUI

struct StatBarView: View {
    var value: Int
    var color: Color
    private let maxValue = 300
    private let progressBarHeight: CGFloat = 20
    private let progressBarWidth: CGFloat = 300
    private var fillPercentage: CGFloat {
        CGFloat(value) / CGFloat(maxValue)
    }

    var body: some View {
        ZStack(alignment: .leading) {
            Rectangle() // Background
                .frame(width: progressBarWidth, height: progressBarHeight)
                .opacity(0.3)
                .foregroundColor(Color.gray)

            Rectangle() // Fill
                .frame(width: min(CGFloat(self.fillPercentage) * progressBarWidth, progressBarWidth), height: progressBarHeight)
                .foregroundColor(color)
                .animation(.linear, value: fillPercentage)
        }
        .cornerRadius(45.0)
    }
}

struct StatBarView_Previews: PreviewProvider {
    static var previews: some View {
        StatBarView(value: 30, color: Color.red)
    }
}
