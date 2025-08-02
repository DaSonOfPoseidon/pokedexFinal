///
/// This file has been through a lot and has lost his header along the way
///
/// Originally created by Jackson Keithley on 4/21/2024
///
/// References:
/// Color Hex Extension: 
/// JSON Base and Pictures: https://github.com/fanzeyi/pokemon.json

import SwiftUI
import Foundation

struct Pokemon: Codable, Identifiable {
    let id: Int
    let name: String
    let height: String
    let weight: String
    let type: [Types]
    let base: Stats
    let strengths, weaknesses: [Types]

    enum CodingKeys: String, CodingKey {
        case id, name, type, base, height, weight
        case strengths = "Strengths"
        case weaknesses = "Weaknesses"
    }
}

struct Stats: Codable {
    let hp: Int
    let attack: Int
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
