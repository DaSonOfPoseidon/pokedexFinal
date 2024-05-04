///
/// This file has been through a lot and has lost his header along the way
///
/// Originally created by Jackson Keithley on 4/21/2024

import SwiftUI
import Foundation

struct Pokemon: Codable, Identifiable {
    let id: Int
    let name: String
    let type: [Types]
    let base: Base
    let strengths, weaknesses: [Types]

    enum CodingKeys: String, CodingKey {
        case id, name, type, base
        case strengths = "Strengths"
        case weaknesses = "Weaknesses"
    }
}

struct Base: Codable {
    let hp: Int
    let attack: Int?
    let defense, spAttack, spDefense, speed: Int

    enum CodingKeys: String, CodingKey {
        case hp = "HP"
        case attack = "Attack"
        case defense = "Defense"
        case spAttack = "Sp. Attack"
        case spDefense = "Sp. Defense"
        case speed = "Speed"
    }
}

enum Types: String, Codable {
    case bug = "Bug"
    case dark = "Dark"
    case dragon = "Dragon"
    case electric = "Electric"
    case fairy = "Fairy"
    case fighting = "Fighting"
    case fire = "Fire"
    case flying = "Flying"
    case ghost = "Ghost"
    case grass = "Grass"
    case ground = "Ground"
    case ice = "Ice"
    case none = "None"
    case normal = "Normal"
    case poison = "Poison"
    case psychic = "Psychic"
    case rock = "Rock"
    case steel = "Steel"
    case water = "Water"
}

func typeColor(type: String) -> String {
        switch type {
        case "Normal":
            return "A8A77A"
        case "Fire":
            return "EE8130"
        case "Water":
            return "6390F0"
        case "Electric":
            return "F7D02C"
        case "Grass":
            return "7AC74C"
        case "Ice":
            return "96D9D6"
        case "Fighting":
            return "C22E28"
        case "Poison":
            return "A33EA1"
        case "Ground":
            return "E2BF65"
        case "Flying":
            return "A98FF3"
        case "Psychic":
            return "F95587"
        case "Bug":
            return "A6B91A"
        case "Rock":
            return "B6A136"
        case "Ghost":
            return "735797"
        case "Dragon":
            return "6F35FC"
        case "Dark":
            return "705746"
        case "Steel":
            return "B7B7CE"
        case "Fairy":
            return "D685AD"
        default:
            return "D3D3D3"
        }
    }

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0) // Default color is black if format is wrong
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
