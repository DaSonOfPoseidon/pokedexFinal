# Jackson's Pokedex

A modern iOS Pokedex application built with SwiftUI, featuring all Pokemon from Generation 1-7 with detailed stats, types, and battle information.

![iOS](https://img.shields.io/badge/iOS-15.0+-blue.svg)
![Swift](https://img.shields.io/badge/Swift-5.9-orange.svg)
![SwiftUI](https://img.shields.io/badge/SwiftUI-3.0+-green.svg)

## Features

- **809 Pokemon**: Complete collection from Generation 1 through Generation 7
- **Search Functionality**: Quickly find Pokemon by name or ID number
- **Detailed Stats**: View HP, Attack, Defense, Sp. Attack, Sp. Defense, and Speed
- **Type Information**: See Pokemon types with color-coded badges
- **Type Effectiveness**: View strengths and weaknesses for battle strategy
- **Responsive Grid Layout**: Efficient LazyVGrid for smooth scrolling
- **Error Handling**: Graceful error recovery with retry functionality
- **Clean Architecture**: Modular, maintainable codebase with MVVM pattern

## Screenshots

### Main View
Browse all Pokemon in a clean, two-column grid layout with instant search.

### Detail View
Explore comprehensive Pokemon information including:
- High-resolution artwork
- Type badges with official Pokemon colors
- Physical stats (Height & Weight)
- Battle stats visualization
- Type weaknesses for battle planning

## Architecture

### Core Components

#### `PokemonDataManager`
Centralized data management with support for:
- Bundle-based JSON loading
- Future remote API integration
- Local caching (planned)
- Async/await support for scalability

#### `TypeColor`
Unified type coloring system using official Pokemon color palettes:
- Normal: `#A8A77A`
- Fire: `#EE8130`
- Water: `#6390F0`
- And more...

#### Error Handling
Robust error management with `DataError` enum:
- File not found handling
- JSON decoding error recovery
- User-friendly error messages
- Retry functionality

### File Structure

```
pokedexFinal/
├── Core Models/
│   ├── PokedexModel.swift          # Pokemon & Stats data models
│   ├── PokemonData.swift           # Data utilities & type colors
│   └── PokemonDataManager.swift    # Data loading manager
├── Helpers/
│   ├── ContentView.swift           # Main list view
│   ├── PokeDetailView.swift        # Pokemon detail screen
│   ├── PokeRowView.swift           # List row component
│   ├── PokeImageView.swift         # Image display component
│   ├── TypeBubbleView.swift        # Type badge component
│   ├── StatsView.swift             # Stats visualization
│   ├── StatBarView.swift           # Individual stat bar
│   └── ErrorView.swift             # Error display UI
└── Data/
    ├── pokedex.json                # Pokemon data (Gen 1-7)
    └── moves.json                  # Pokemon moves data
```

## Performance Optimizations

### LazyVGrid Implementation
Replaced double iteration (O(2n)) with efficient LazyVGrid:
- Single pass through Pokemon array (O(n))
- Lazy loading of visible items only
- Smooth scrolling even with 809+ Pokemon

### Result-Based Error Handling
Eliminated app crashes from:
- Missing or corrupted JSON files
- Malformed Pokemon data
- Bundle loading failures

## Getting Started

### Requirements
- iOS 15.0 or later
- Xcode 14.0 or later
- Swift 5.9 or later

### Installation

1. Clone the repository:
```bash
git clone https://github.com/DaSonOfPoseidon/pokedexFinal.git
cd pokedexFinal
```

2. Open the project in Xcode:
```bash
open pokedexFinal.xcodeproj
```

3. Select your target device or simulator

4. Build and run (⌘R)

## Usage

### Searching Pokemon
1. Tap the search bar at the top of the screen
2. Type Pokemon name (e.g., "Pikachu") or ID number (e.g., "25")
3. Results filter in real-time

### Viewing Details
1. Tap any Pokemon card in the grid
2. Scroll to see complete stats and type information
3. Use the back button to return to the main list

## Future Enhancements

### Planned Features
- [ ] Generation 8 (Sword/Shield) - 96 Pokemon
- [ ] Generation 9 (Scarlet/Violet) - 120 Pokemon
- [ ] Remote data updates (no app update required)
- [ ] Favorites system with persistence
- [ ] Type effectiveness calculator
- [ ] Advanced filtering (by type, generation, stats)
- [ ] Sort options (number, name, type)
- [ ] Dark mode optimization
- [ ] Stats comparison between Pokemon
- [ ] Evolution chain visualization
- [ ] Move set details
- [ ] Offline mode with caching

### Technical Roadmap
- [ ] PokeAPI integration for live data
- [ ] Unit test coverage
- [ ] UI/UX tests
- [ ] Localization support
- [ ] iPad optimization
- [ ] macOS Catalyst version

## Data Sources

- **Pokemon Data**: [pokemon.json by fanzeyi](https://github.com/fanzeyi/pokemon.json)
- **Type Colors**: Official Pokemon type color palette
- **Images**: Pokemon artwork (Generations 1-7)

## Code Improvements Implemented

### Critical Fixes
- ✅ Replaced `fatalError()` with `Result<T, Error>` pattern
- ✅ Fixed double iteration performance issue
- ✅ Added comprehensive error handling

### High Priority
- ✅ Created `PokemonDataManager` for scalable data loading
- ✅ Implemented search functionality
- ✅ Added LazyVGrid for better performance
- ✅ Pokemon count badge

### Code Quality
- ✅ Unified `TypeColor` struct (removed duplicate functions)
- ✅ Added MARK comments for organization
- ✅ Created reusable `ErrorView` component
- ✅ Deprecated old functions with migration path

## Technical Details

### Data Models

```swift
struct Pokemon: Codable, Identifiable {
    let id: Int
    let name: String
    let height: String
    let weight: String
    let type: [Types]
    let base: Stats
    let strengths, weaknesses: [Types]
}

struct Stats: Codable {
    let hp: Int
    let attack: Int
    let defense, spAttack, spDefense, speed: Int
}

enum Types: String, Codable {
    case normal, fire, water, electric, grass, ice
    case fighting, poison, ground, flying, psychic
    case bug, rock, ghost, dragon, dark, steel, fairy
}
```

### Error Handling

```swift
enum DataError: Error {
    case fileNotFound(String)
    case decodingFailed(Error)
}

// Usage
let result = decodePokemon(from: "pokedex")
switch result {
case .success(let pokemon):
    // Handle pokemon data
case .failure(let error):
    // Show error UI with retry option
}
```

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

### Development Guidelines
1. Follow Swift style guidelines
2. Add comments for complex logic
3. Update README for new features
4. Ensure backward compatibility
5. Test on multiple iOS versions

## License

This project is for educational purposes. Pokemon and all related properties are © Nintendo/Game Freak.

## Author

**Jackson Keithley**
- Created: April 20, 2024
- Last Updated: November 6, 2024

## Acknowledgments

- Thanks to [fanzeyi](https://github.com/fanzeyi) for the comprehensive Pokemon JSON dataset
- Pokemon © Nintendo/Game Freak
- SwiftUI documentation and community
- Stack Overflow Swift community

## Version History

### Version 2.0 (November 2024)
- Implemented PokemonDataManager for scalable data loading
- Added search functionality
- Fixed critical performance issues (double iteration)
- Replaced fatalError with proper error handling
- Created unified TypeColor system
- Added comprehensive error recovery UI
- Pokemon count badge
- Improved code organization and documentation

### Version 1.0 (April 2024)
- Initial release
- Support for Gen 1-7 Pokemon (809 total)
- Basic grid layout
- Detail view with stats
- Type and weakness information

---

**Built with ❤️ using SwiftUI**
