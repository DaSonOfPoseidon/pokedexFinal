//
//  ErrorView.swift
//  pokedexFinal
//
//  Created for graceful error handling
//

import SwiftUI

struct ErrorView: View {
    let error: DataError
    let retryAction: () -> Void

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "exclamationmark.triangle.fill")
                .font(.system(size: 60))
                .foregroundColor(.orange)

            Text("Oops! Something went wrong")
                .font(.title2)
                .fontWeight(.bold)

            Text(error.localizedDescription)
                .font(.body)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)

            Button(action: retryAction) {
                Label("Try Again", systemImage: "arrow.clockwise")
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding(.horizontal, 30)
                    .padding(.vertical, 12)
                    .background(Color(hex: "#C0392B"))
                    .cornerRadius(10)
            }
        }
        .padding()
    }
}

#Preview {
    ErrorView(error: .fileNotFound("pokedex")) {
        print("Retry tapped")
    }
}
